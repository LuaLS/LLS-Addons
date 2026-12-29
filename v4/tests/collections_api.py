"""Filesystem and collection regression tests maintained alongside the declarations."""

from consumer import check_invalid, check_values


def check_penlight(client, folder):
    modules = (
        'app array2d class compat comprehension config data Date dir file func input lapp '
        'lexer List luabalanced Map MultiMap operator OrderedMap path permute pretty seq '
        'Set sip stringio stringx tablex template test text types url utils xml'
    ).split()

    def sample(name, lines, results, methods):
        text = '\n'.join(lines) + '\n'
        file = folder / (name + '.lua')
        file.write_bytes(text.encode())
        document = {'uri': file.as_uri()}
        client.send(method='textDocument/didOpen', params={
            'textDocument': dict(document, languageId='lua', text=text, version=1),
        })

        def query(method, line, column):
            return client.request('textDocument/' + method, textDocument=document,
                                  position={'line': line, 'character': column}) or {}

        issues = client.request('textDocument/diagnostic', textDocument=document)['items']
        errors = [(item['range']['start']['line'], item.get('code')) for item in issues
                  if item.get('severity', 1) <= 2 and not item.get('tags')]
        if errors:
            raise ValueError(f'Unexpected diagnostics in {name}: {errors[:8]}')
        for variable, expected in results.items():
            line = next(j for j, s in enumerate(lines) if s.startswith('local ' + variable + ' '))
            hover = query('hover', line, len('local '))
            if f'local {variable}: {expected}\n' not in hover.get('contents', {}).get('value', ''):
                raise ValueError(f'{name} expected {variable} to be {expected}, got {hover}')
        for method, source in methods.items():
            line = next(j for j, s in enumerate(lines) if method + '(' in s)
            start = lines[line].index(method + '(')
            choices = query('completion', line, start)
            items = choices.get('items', []) if isinstance(choices, dict) else choices
            sig = query('signatureHelp', line, start + len(method) + 1)
            if not sig.get('signatures') or not any(item['label'].split('(')[0] == method for item in items):
                raise ValueError(f'Missing {method} completion or signature in {name}')
            definitions = query('definition', line, start + 1)
            if not any((d.get('targetUri') or d['uri']).endswith(f'/pl/{source}.lua')
                       for d in definitions):
                raise ValueError(f'Wrong {method} definition in {name}: {definitions}')
        if name == 'globals':
            for line, module in enumerate(modules):
                start = lines[line].index('= ') + 2
                definitions = query('definition', line, start)
                if not any((d.get('targetUri') or d['uri']).endswith('/features/globals/pl-globals.lua')
                           for d in definitions):
                    raise ValueError(f'Missing global declaration for {module}')

    sample('globals', [f'local ref{i} = {module}' for i, module in enumerate(modules)] + [
        'local n = tablex.size({})', 'local xs = List()', 'xs:append(1)', 'print(n)',
        'local derived = class(List)', 'local instance = derived()', 'local yes = xs:is_a(List)',
    ], {'n': 'integer', 'xs': 'pl.List<any>', 'instance': 'pl.Instance', 'yes': 'boolean'},
        {'size': 'tablex', 'append': 'List'})
    sample('entry', [
        "local loaded = require 'pl'", 'local xs = List({1, 2})', 'local copy = List(xs)',
        'local n = copy:append(3):len()',
    ], {'loaded': 'true', 'xs': 'pl.List<integer>', 'copy': 'pl.List<integer>', 'n': 'integer'}, {'append': 'List'})
    sample('direct', [
        "local List = require 'pl.List'", 'local xs = List()', 'local ys = List.new()',
        'local zs = xs:append(2)', "local tablex = { size = function() return 'own' end }",
        'local custom = tablex.size()',
    ], {'xs': 'pl.List<any>', 'ys': 'pl.List<any>', 'zs': 'pl.List<any>', 'custom': "'own'"}, {'append': 'List'})
    sample('isolated', [
        "local import = require 'pl.import_into'", 'local env, same = import()',
        'local n = env.tablex.size({})', 'local xs = same.List()', 'xs:append(1)',
        'local isolated, shadow = import(true)', 'local count = isolated.tablex.size({})',
        'local writes = shadow', "local first, second = import({file = 'own', utils = 1})",
        'local own = first.file', 'local util = second.utils', 'local other = second.tablex.size({})',
        "local p = require 'pl.import_into'()", 'local list = p.List({1})',
    ], {'n': 'integer', 'xs': 'pl.List<any>', 'count': 'integer', 'writes': 'table', 'own': "'own'",
        'util': 'pl.utils', 'other': 'integer', 'list': 'pl.List<integer>'}, {'size': 'tablex', 'append': 'List'})
    sample('maps', [
        'local m = Map({x = 1})', 'local copy = Map(m)', 'local keys = m:keys()',
        'local copySize = copy:len()',
        'local mm = MultiMap({x = {1, 2}})', 'local fromMap = MultiMap(m)',
        'local count = mm:len()', 'local multiCopy = MultiMap(mm)',
        'local ordered = OrderedMap()', "ordered:insert(1, 'x', 1)",
        'local inherited = ordered:is_a(Map)', 'local derived = class(Map)',
        'local instance = derived()',
    ], {'m': 'pl.Map<string, integer>', 'copy': 'pl.Map<string, integer>', 'copySize': 'integer',
        'keys': 'pl.List<string>', 'mm': 'pl.MultiMap<string, integer>',
        'fromMap': 'pl.MultiMap<string, integer>', 'multiCopy': 'pl.MultiMap<string, pl.List<integer>>',
        'count': 'integer',
        'ordered': 'pl.OrderedMap<any, any>', 'inherited': 'boolean', 'instance': 'pl.Instance'},
        {'keys': 'Map', 'len': 'Map', 'insert': 'OrderedMap'})
    sample('sets', [
        "local Set = require 'pl.Set'", "local Map = require 'pl.Map'",
        'local empty = Set()', 'local s = Set({1})', 'local copy = Set(s)',
        'local result = s + 2', 'local count = Set.len(result)', 'local map = Map(s)',
    ], {'empty': 'pl.Set<any>', 's': 'pl.Set<integer>', 'copy': 'pl.Set<integer>', 'result': 'pl.Set<integer>',
        'count': 'integer', 'map': 'pl.Map<integer, boolean>'}, {'len': 'Set'})
    sample('dates', [
        'local d = Date()', "local utc = Date('utc')", 'local copy = Date(d)',
        'local other = Date(2026, 12, 29, 10)', 'local localTime = utc:toLocal()',
        'local diff = other - d', 'local interval = Date.Interval(1)',
        'local minutes = interval:min()', 'local parser = Date.Format()',
        "local fmt = Date.Format('yyyy')", 'local rendered = fmt:tostring(d)',
    ], {'d': 'pl.Date', 'utc': 'pl.Date', 'copy': 'pl.Date', 'other': 'pl.Date',
        'localTime': 'pl.Date', 'diff': 'pl.Date.Interval', 'interval': 'pl.Date.Interval',
        'minutes': 'integer', 'parser': 'pl.Date.Format', 'fmt': 'pl.Date.Format',
        'rendered': 'string'}, {'toLocal': 'Date', 'min': 'Date', 'tostring': 'Date'})
    sample('classes', [
        "local env = require 'pl.import_into'()", 'local m = env.Map()',
        'local s = env.Set(m)', 'local count = env.Set.len(s)', 'local mm = env.MultiMap()',
        'local om = env.OrderedMap({x = 1})', 'local d = env.Date()',
    ], {'m': 'pl.Map<any, any>', 's': 'pl.Set<any>', 'count': 'integer', 'mm': 'pl.MultiMap<any, any>',
        'om': 'pl.OrderedMap<string, integer>', 'd': 'pl.Date'}, {'len': 'Set'})


def check_penlight_arrays(open_sample):
    lines = [
        "local tx = require 'pl.tablex'",
        "local List = require 'pl.List'",
        "local numbers = tx.new(3, function(i)",
        "    local index = i",
        "    return i",
        "end)",
        "local item = numbers[2]",
        "local records = tablex.new(2, function(i) return { id = i } end)",
        "local id = records[1].id",
        "local flags = tx.new(2, false)",
        "local flag = flags[1]",
        "local blank = tx.new(2)",
        "local nulls = tx.new(2, nil)",
        "local ints = tx.range(1, 3)",
        "local floats = tx.range(3, 1, -0.5)",
        "local fractional = List.range(0.5, 3, 0.5)",
        "local list = List.range(3)",
        "local whole = list:slice()",
        "local partial = list:slice(-2):chop(1)",
        "local chopped = whole:chop()",
        "local again = tx.removevalues(list, -1):append(9)",
        "local ranges = tx.sub(list, -1)",
        "local letters = { 'a', 'b' }",
        "local all = tx.sub(letters)",
        "local tail = tx.sub(letters, -1)",
        "local head = tx.sub(letters, nil, 1)",
        "local before = letters[1]",
        "local remove = tx.removevalues",
        "local trimmed = remove(letters, 1, -1)",
        "local remaining = letters[1]",
        "local output = trimmed[1]",
        "local empty = tx.removevalues({})",
        "local missing = empty[1]",
        "local clearable = { 1, 2 }",
        "tx.clear(clearable, 2)",
        "local cleared = clearable[2]",
        "---@param (readonly) src string[]",
        "local function read(src)",
        "    return tx.sub(src, -2)",
        "end",
    ]
    query, issues = open_sample('penlight_arrays', lines)
    check_values(query, issues, lines, dict(
        index='integer', item='integer', id='integer', flag='false',
        ints='pl.List<integer>', floats='pl.List<number>', fractional='pl.List<number>',
        whole='pl.List<integer>', partial='pl.List<integer>', chopped='pl.List<integer>',
        again='pl.List<integer>', ranges='pl.List<integer>',
        all='pl.List<string>', tail='pl.List<string>', head='pl.List<string>', before="'a'", remaining='string | nil',
        output="'a' | 'b' | nil", missing='nil', cleared='integer | nil',
    ), 'penlight arrays')

    invalid = [
        ("local tx = require 'pl.tablex'", None),
        ("local List = require 'pl.List'", None),
        ("local list = List{ 1, 2 }", None),
        ("local wrongSize = tx.new('two', false)", 'type-param-mismatch'),
        ("local wrongStep = tx.range(1, 2, 'half')", 'type-param-mismatch'),
        ("local wrongEnd = tx.sub({}, 1, 'end')", 'type-param-mismatch'),
        ("local wrongStart = list:slice('first')", 'type-param-mismatch'),
        ("list:chop(1, false)", 'type-param-mismatch'),
        ("list:slice_assign(1)", 'missing-parameter'),
        ("tx.removevalues(false)", 'type-param-mismatch'),
        ("---@param (readonly) src string[]", None),
        ("---@param (readonly) ls pl.List", None),
        ("local function modify(src, ls)", None),
        ("    tx.clear(src)", 'type-assign-mismatch'),
        ("    tx.removevalues(src, -1)", 'type-assign-mismatch'),
        ("    ls:clear()", 'type-assign-mismatch'),
        ("    ls:chop()", 'type-assign-mismatch'),
        ("end", None),
    ]
    check_invalid(open_sample, 'penlight_invalid_arrays', invalid)


def check_penlight_lists(open_sample):
    lines = [
        "local L = require 'pl.List'",
        "local tx = require 'pl.tablex'",
        "local ints = L{1, 2}",
        "local copied = L.new(L(ints)):append(3):slice(-2):reverse()",
        "local last = copied[1]",
        "local records = L.new({{id=1}, {id=2}})",
        "local recordCopy = L(L.new(records))",
        "local field = recordCopy[1].id",
        "local filtered = ints:filter(function(x)",
        "    local candidate = x",
        "    return x > 0",
        "end)",
        "local labels = filtered:map(function(i)",
        "    local input = i",
        "    return tostring(i)",
        "end)",
        "local label = labels[1]",
        "local lengths = labels:map(function(v) return #v end)",
        "local pair = ints:map2(function(a, b)",
        "    local left = a",
        "    local right = b",
        "    return b .. tostring(a)",
        "end, labels)",
        "local paired = pair[1]",
        "local converted = L{1,2}:transform(function(n) return tostring(n) end)",
        "local missing = ints:map(function(i) return nil end)",
        "local padded = missing[1]",
        "local maybe = tx.imap(function(n) if n > 0 then return 'ok' end return nil end, ints)",
        "local alt = maybe[1]",
        "local nextItem = ints:iter()",
        "local current = nextItem()",
        "local iterate = L.iterate(labels)",
        "local word = iterate()",
        "local removed = labels:pop()",
        "local total = ints:reduce(function(a, b) return a + b end)",
        "local both = L({1, 2.5})",
        "local flags = L.new({true}):append(false)",
        "local parts = L.split('a b')",
        "local chars = L('ab')",
        "local names = dir.getfiles('.')",
        "local rows = stringx.splitlines('a')",
        "local pieces = stringx.split('a b')",
        "local keys = tx.keys({id=1})",
        "local values = tx.values({id=1})",
        "local strings = tx.sub({'a','b'},1):append('c')",
        "local plain = L()",
        "local untyped = L({})",
        "---@type pl.List",
        "local legacy",
        "legacy:append(false)",
        "local oldItem = legacy[1]",
        "---@type pl.List<string>",
        "local explicit",
        "local text = explicit:clone()[1]",
        "local seq = L.range(1,3)",
        "local el = seq[2]",
        "local cat = seq .. ints",
        "local endItem = cat[1]",
        "local mixedList = labels .. ints",
        "---@type pl.Class",
        "local klass = L",
        "---@param base pl.Class",
        "local function accept(base) end",
        "accept(L)",
    ]
    query, issues = open_sample('penlight_lists', lines)
    check_values(query, issues, lines, dict(
        copied='pl.List<integer>', last='integer', field='1 | 2',
        filtered='pl.List<integer>', candidate='integer', input='integer', label='string',
        lengths='pl.List<integer>', left='integer', right='string', paired='string',
        converted='pl.List<string>', padded='false', alt="'ok' | false",
        current='integer | nil', word='string | nil', removed='string | nil', total='integer | nil',
        both='pl.List<number>', flags='pl.List<boolean>', parts='pl.List<string>', chars='pl.List<string>',
        names='pl.List<string>', rows='pl.List<string>', pieces='pl.List<string>', keys='pl.List<string>',
        values='pl.List<integer>', strings='pl.List<string>', plain='pl.List<any>', untyped='pl.List<any>',
        oldItem='any', text='string', el='integer', endItem='integer', mixedList='pl.List<any>',
    ), 'penlight lists')

    invalid = [
        ("local L = require 'pl.List'", None),
        ("---@type pl.List<integer>", None),
        ("local xs", None),
        ("---@type pl.List<string>", None),
        ("local ys", None),
        ("xs[1] = 'bad'", 'type-assign-mismatch'),
        ("xs:append('bad')", 'type-param-mismatch'),
        ("xs:insert(1, false)", 'type-param-mismatch'),
        ("xs:put('bad')", 'type-param-mismatch'),
        ("xs:extend(ys)", 'type-param-mismatch'),
        ("xs:splice(1, ys)", 'type-param-mismatch'),
        ("xs:slice_assign(1, 2, ys)", 'type-param-mismatch'),
        ("local labels = L{1, 2}:map(function(i) return tostring(i) end)", None),
        ("labels:append(3)", 'type-param-mismatch'),
        ("local copy = L.new(ys)", None),
        ("copy:append(false)", 'type-param-mismatch'),
        ("local seq = tablex.range(1, 4)", None),
        ("seq:append('bad')", 'type-param-mismatch'),
    ]
    check_invalid(open_sample, 'penlight_invalid_lists', invalid)


def check_penlight_maps(open_sample):
    lines = [
        "local M = require 'pl.Map'",
        "local scores = M{one=1, two=2}",
        "local key = scores:keys()[1]",
        "local value = scores:values()[1]",
        "local pair = scores:items()[1]",
        "local pairKey = pair[1]",
        "local pairValue = pair[2]",
        "local missing = scores:get('other')",
        "local indexed = scores['other']",
        "local selected = scores:getvalues({'one', 'missing'})",
        "local selectedItem = selected[1]",
        "local default = scores:setdefault('third',3)",
        "local updated = scores:update({total=6})",
        "scores:set('one', 4)",
        "scores:set('two', nil)",
        "scores['third'] = nil",
        "for k,v in scores:iter() do",
        "    local loopKey = k",
        "    local loopValue = v",
        "end",
        "local iter, state, first = scores:iter()",
        "local step = iter(state, first)",
        "local records = Map{[1]={id=1}, [2]={id=2}}",
        "local id = records:values()[1].id",
        "local copied = M(M(records))",
        "local copiedId = copied:values()[1].id",
        "local twice = M(M(scores))",
        "local copiedKey = twice:keys()[1]",
        "local copiedValue = twice:values()[1]",
        "local env = require 'pl.import_into'()",
        "local flags = env.Map{enabled=true}",
        "local enabled = flags:get('enabled')",
        "local inherited = scores:is_a(M)",
        "local empty = M()",
        "local blank = M({})",
        "---@type pl.Map",
        "local legacy",
        "legacy:set('key',1)",
        "legacy:set(1,'str')",
        "---@type pl.Map<integer, string>",
        "local typed",
        "local name = typed:get(1)",
        "local firstKey = typed:keys()[1]",
        "---@type table<string, boolean>",
        "local source",
        "local fromSource = M(source)",
    ]
    query, issues = open_sample('penlight_maps', lines)
    check_values(query, issues, lines, dict(
        scores='pl.Map<string, integer>', key='string', value='integer', pairKey='string', pairValue='integer',
        missing='integer | nil', indexed='integer | nil', selectedItem='integer | nil', default='integer',
        updated='pl.Map<string, integer>', loopKey='string', loopValue='integer', step='string',
        id='1 | 2', flags='pl.Map<string, boolean>', enabled='boolean | nil', inherited='boolean',
        empty='pl.Map<any, any>', blank='pl.Map<any, any>', name='string | nil', firstKey='integer',
        fromSource='pl.Map<string, boolean>', copiedKey='string', copiedValue='integer', copiedId='1 | 2',
    ), 'penlight maps')

    invalid = [
        ("local M = require 'pl.Map'", None),
        ("local d = M{count=1}", None),
        ("d:set(1, 2)", 'type-param-mismatch'),
        ("d:set('total', 'bad')", 'type-param-mismatch'),
        ("d['other'] = true", 'type-assign-mismatch'),
        ("d:setdefault('test', 'bad')", 'type-param-mismatch'),
        ("local wrongKey = d:get(2)", 'type-param-mismatch'),
        ("local bad = d:getvalues({1})", 'type-param-mismatch'),
        ("d:update({count='bad'})", 'type-param-mismatch'),
        ("d:set('x',nil)", None),
        ("d['other'] = nil", None),
        ("---@param (readonly) src pl.Map<string,integer>", None),
        ("local function read(src)", None),
        ("    local get = src:get('x')", None),
        ("    local keys = src:keys()", None),
        ("    src:set('x',1)", 'type-assign-mismatch'),
        ("    src:setdefault('y',2)", 'type-assign-mismatch'),
        ("    src:update({z=1})", 'type-assign-mismatch'),
        ("end", None),
    ]
    check_invalid(open_sample, 'penlight_invalid_maps', invalid)


def check_penlight_collections(open_sample):
    lines = [
        "local L = require 'pl.List'",
        "local M = require 'pl.Map'",
        "local MM = require 'pl.MultiMap'",
        "local O = require 'pl.OrderedMap'",
        "local S = require 'pl.Set'",
        "local map = M{a=1}",
        "local multi = MM{a={1,2}, b={3,4}}",
        "local group = multi:get('a')",
        "local first = multi:values()[1][1]",
        "local fromMap = MM(map)",
        "local nested = MM(multi)",
        "local rows = MM{a={{id=1},{id=2}}}",
        "local id = rows:values()[1][1].id",
        "local emptyGroup = MM{a={}}",
        "local groups = L{1,2}:partition(function(i) return tostring(i) end)",
        "local missing = L{1}:partition(function() return nil end)",
        "local ordered = O{{a=1},{b=2}}",
        "local once = O(ordered)",
        "local copy = O(once)",
        "local nestedCopy = O(O(ordered))",
        "local nestedMulti = MM(O{a=1})",
        "local keys = copy:keys()",
        "local values = copy:values()",
        "local result = ordered:insert(1,'a'):set('c',3):sort()",
        "local updated = ordered:update({x=2})",
        "local entry = ordered:get('x')",
        "for key,value in ordered:iter() do",
        "    local loopKey = key",
        "    local loopValue = value",
        "end",
        "local direct = O{first=false}",
        "local plain = O({})",
        "local names = S{'a','b'}",
        "local again = S(names)",
        "local fromKeys = S(map)",
        "local ints = S(L{1,2})",
        "---@type integer[]",
        "local numbers",
        "local typed = S(numbers)",
        "local item = S.values(typed)[1]",
        "---@type (string | nil)[]",
        "local words",
        "local optional = S(words)",
        "---@type { id: integer }[]",
        "local records",
        "local recordSet = S(records)",
        "local blank = {}",
        "local emptyAlias = S(blank)",
        "local exists = names['a']",
        "local items = S.values(names)",
        "local lengths = S.map(names,function(s) return #s end)",
        "local all = S.union(names,ints)",
        "local plus = names + 'c'",
        "local merged = names + again",
        "local both = names * again",
        "local diff = names - 'a'",
        "local sym = names ^ again",
        "local count = #names",
        "local empty = S{}",
        "local tablex = require 'pl.tablex'",
        "local set = tablex.makeset{1,2}",
        "local env = require 'pl.import_into'()",
        "local other = env.MultiMap{a={1,2}}",
        "local original = env.OrderedMap{x=1}",
        "local flags = env.Set{true,false}",
    ]
    query, issues = open_sample('penlight_collections', lines)
    check_values(query, issues, lines, dict(
        multi='pl.MultiMap<string, integer>', group='pl.List<integer> | nil', first='integer',
        fromMap='pl.MultiMap<string, integer>', nested='pl.MultiMap<string, pl.List<integer>>',
        id='1 | 2', emptyGroup='pl.MultiMap<string, any>', groups='pl.MultiMap<string, integer>',
        missing="pl.MultiMap<'<nil>', integer>", ordered='pl.OrderedMap<string, integer>',
        nestedCopy='pl.OrderedMap<string, integer>', nestedMulti='pl.MultiMap<string, integer>',
        typed='pl.Set<integer>', item='integer', optional='pl.Set<string>',
        recordSet='pl.Set<{ id: integer }>', emptyAlias='pl.Set<any>',
        copy='pl.OrderedMap<string, integer>', keys='pl.List<string>', values='pl.List<integer>',
        result='pl.OrderedMap<string, integer>', updated='pl.OrderedMap<string, integer> | nil',
        entry='integer | nil', loopKey='string', loopValue='integer',
        direct='pl.OrderedMap<string, boolean>', plain='pl.OrderedMap<any, any>',
        names='pl.Set<string>', again='pl.Set<string>', fromKeys='pl.Set<string>', ints='pl.Set<integer>',
        exists='true | nil', items='pl.List<string>', lengths='pl.Set<integer>', all='pl.Set<string | integer>',
        plus='pl.Set<string>', merged='pl.Set<string>', both='pl.Set<string>', diff='pl.Set<string>',
        sym='pl.Set<string>', count='integer', empty='pl.Set<any>', set='pl.Set<integer>',
        other='pl.MultiMap<string, integer>', original='pl.OrderedMap<string, integer>', flags='pl.Set<boolean>',
    ), 'penlight collections')

    invalid = [
        ("local O = require 'pl.OrderedMap'", None),
        ("local MM = require 'pl.MultiMap'", None),
        ("local S = require 'pl.Set'", None),
        ("local M = require 'pl.Map'", None),
        ("local m = MM{a={1,2}}", None),
        ("m:set(1, 3)", 'type-param-mismatch'),
        ("m:set('x','bad')", 'type-param-mismatch'),
        ("m:set('x',nil)", None),
        ("m:update(M{x=1})", None),
        ("m:update({a={1}})", None),
        ("m:update({})", None),
        ("m:update({a={false}})", 'type-param-mismatch'),
        ("m:update({a=1})", 'type-param-mismatch'),
        ("m:update({a={1},b={'bad'}})", 'type-param-mismatch'),
        ("m:update(M{x=true})", 'type-param-mismatch'),
        ("---@type pl.Map<string,boolean>", None),
        ("local wrong", None),
        ("m:update(wrong)", 'type-param-mismatch'),
        ("---@type pl.Map<string,integer>", None),
        ("local good", None),
        ("m:update(good)", None),
        ("local o = O{{a=1},{b=2}}", None),
        ("o:set('x',3)", None),
        ("o:set('a',nil)", None),
        ("o:set('x',false)", 'type-param-mismatch'),
        ("o:insert(1,3,1)", 'type-param-mismatch'),
        ("o:insert(1,'x')", None),
        ("o:insert(1,'x',false)", 'type-param-mismatch'),
        ("o:update({{a=3},{b=4}})", None),
        ("o:update({})", None),
        ("o:update({x=3})", None),
        ("o:update(o)", None),
        ("o:update(good)", None),
        ("o:update(M{x=1})", None),
        ("o:update({x='bad'})", 'type-param-mismatch'),
        ("o:update({{x=false}})", 'type-param-mismatch'),
        ("o:update({{x=1},{y=false}})", 'type-param-mismatch'),
        ("o:update({1})", 'type-param-mismatch'),
        ("o:update(O{x=false})", 'type-param-mismatch'),
        ("---@type pl.OrderedMap<string,boolean>", None),
        ("local bad", None),
        ("o:update(bad)", 'type-param-mismatch'),
        ("local numeric = O{[3]='v'}", None),
        ("numeric:update({[3]='ok'})", None),
        ("numeric:update({{[3]='ok'}})", None),
        ("numeric:update({[3]=true})", 'type-param-mismatch'),
        ("numeric:update({{[3]=false}})", 'type-param-mismatch'),
        ("o:sort(function(a,b) return a<b end)", None),
        ("local s = S{'x'}", None),
        ("s['x'] = false", 'type-assign-mismatch'),
        ("s['x'] = nil", None),
        ("s['a'] = true", None),
        ("---@param (readonly) a pl.MultiMap<string,integer>", None),
        ("---@param (readonly) b pl.OrderedMap<string,integer>", None),
        ("local function test(a,b)", None),
        ("    a:set('x',1)", 'type-assign-mismatch'),
        ("    a:update({foo={1}})", 'type-assign-mismatch'),
        ("    b:set('x',1)", 'type-assign-mismatch'),
        ("    b:insert(1,'x',1)", 'type-assign-mismatch'),
        ("    b:sort()", 'type-assign-mismatch'),
        ("    b:update({a=2})", 'type-assign-mismatch'),
        ("end", None),
    ]
    check_invalid(open_sample, 'penlight_invalid_collections', invalid)


def check_lfs(open_sample, name):
    if name == 'penlight':
        lines = [
            "local path = require 'pl.path'",
            "local size = path.attrib('.', 'size')",
            "local link = path.link_attrib('.', 'target')",
            "local nextEntry, directory = path.dir('.')",
            "local first = nextEntry(directory)",
            "directory:close()",
            "local cwd = path.currentdir()",
            "local created = path.mkdir('dir')",
            "local removed = path.rmdir('dir')",
            "local changed = path.chdir('.')",
        ]
        query, issues = open_sample('path_exports', lines)
        check_values(query, issues, lines, dict(
            size='integer | nil', link='string | nil', first='string | nil', cwd='string | nil',
            created='true | nil', removed='true | nil', changed='true | nil',
        ), 'pl.path')
        return

    lines = [
        "local fs = require 'lfs'",
        "local details, message, code = fs.attributes('.')",
        "local detail = assert(details)",
        "local mode = detail.mode",
        "local permissions = detail.permissions",
        "local blocks = detail.blocks",
        "local errorCode = code",
        "local errorMessage = message",
        "local byName = fs.attributes('.', 'size')",
        "local byMode = lfs.attributes('.', 'mode')",
        "local buf = {}",
        "local result = fs.attributes('.', buf)",
        "local inPlace = buf.size",
        "local filled = assert(result).size",
        "local links = { size = 'old', extra = true }",
        "fs.symlinkattributes('.', links)",
        "local prior = links.size",
        "local extra = links.extra",
        "local destination = links.target",
        "local link = assert(fs.symlinkattributes('.'))",
        "local path = link.target",
        "local linkMode = link.mode",
        "local target = fs.symlinkattributes('.', 'target')",
        "local name = fs.symlinkattributes('.', 'permissions')",
        "local step, state = fs.dir('.')",
        "local entry = step(state)",
        "local other = state:next()",
        "state:close()",
        "for file in fs.dir('.') do",
        "    local filename = file",
        "    print(filename)",
        "end",
        "local lock = assert(fs.lock_dir('.'))",
        "lock:free()",
        "local changed = fs.setmode(io.stdout, 'binary')",
        "local locked = fs.lock(io.stdout, 'w')",
        "local unlocked = fs.unlock(io.stdout)",
        "local touched = fs.touch('file')",
        "local linked = fs.link('a', 'b')",
        "local version = fs._VERSION",
        "local description = lfs._DESCRIPTION",
    ]
    query, issues = open_sample('filesystem', lines)
    check_values(query, issues, lines, dict(
        detail='LuaFileSystem.Attributes', mode='LuaFileSystem.AttributeMode', permissions='string',
        blocks='integer | nil', errorCode='nil | integer', errorMessage='nil | string',
        byName='integer | nil', byMode='LuaFileSystem.AttributeMode | nil',
        inPlace='integer | nil', filled='integer', prior="integer | 'old'", extra='true',
        destination='string | nil', path='string | nil', linkMode='LuaFileSystem.AttributeMode',
        target='string | nil', name='string | nil', entry='string | nil', other='string | nil',
        filename='string', lock='LuaFileSystem.Lock', changed='true | nil', locked='true | nil',
        unlocked='true | nil', touched='true | nil', linked='true | nil', version='string',
        description='string',
    ), 'luafilesystem')
    attributes = set('dev ino mode nlink uid gid rdev access modification change size permissions blocks blksize'.split())
    for variable, key, expected in [
        ('byName', 'size', attributes), ('target', 'target', attributes | {'target'}),
        ('locked', 'w', {'r', 'w', 'u'}),
    ]:
        line = next(i for i, text in enumerate(lines) if text.startswith('local ' + variable + ' ='))
        column = lines[line].index("'" + key + "'") + 1
        items = query('completion', line, column)
        labels = {item['label'].strip("'\"") for item in (items['items'] if isinstance(items, dict) else items)}
        if labels != expected:
            raise ValueError(f'{variable} candidates differ: {labels ^ expected}')
    for call in ('state:next()', 'state:close()', 'lock:free()'):
        line = next(i for i, text in enumerate(lines) if call in text)
        column = lines[line].index('(')
        if not query('signatureHelp', line, column + 1).get('signatures') or not query('definition', line, column - 1):
            raise ValueError(f'Missing signature or definition for {call}')
    check_invalid(open_sample, 'filesystem_invalid', [
        ("local fs = require 'lfs'", None),
        ("fs.lock(io.stdout, 'a')", 'type-param-mismatch'),
        ("fs.setmode('file', 'binary')", 'type-param-mismatch'),
        ("fs.attributes('.', 'target')", 'type-param-mismatch'),
        ("fs.symlinkattributes('.', 'bogus')", 'type-param-mismatch'),
        ("fs.attributes('.', false)", 'type-param-mismatch'),
        ("fs.setmode(io.stdout, 'append')", 'type-param-mismatch'),
        ("fs.lock('file', 'w')", 'type-param-mismatch'),
        ("local step = fs.dir('.')", None),
        ("step()", 'missing-parameter'),
    ])


def check_bulk_arrays(open_sample, name):
    lines = ["local tablex = require 'pl.tablex'"]
    lines.append("local src = { 'red', 'blue' }")
    copied = "'red' | 'blue'"
    expected = {}

    def copy(key, path, args):
        lines.extend([
            f'local {key} = {{}}',
            f'local {key}Result = {path}({key}, {args})',
            f'local {key}Item = {key}[1]',
            f'local {key}Output = {key}Result[1]',
        ])
        expected[key + 'Item'] = copied
        expected[key + 'Output'] = copied

    append = 'tablex.insertvalues'
    copy('positioned', append, '1, src')
    copy('copied', 'tablex.icopy', 'src')
    copy('moved', 'tablex.move', 'src, 1, 1, 2')
    lines.extend([
        "local numbers = {}",
        "tablex.set(numbers, function(i) return i end, 1, 2)",
        "local generated = numbers[1]",
        "local flags = {}",
        "tablex.set(flags, false, 1, 2)",
        "local flag = flags[1]",
        "local changed = { 1 }",
        "tablex.set(changed, function(i) return 'x' end, 1, 1)",
        "local replacement = changed[1]",
    ])
    expected.update(generated='integer', flag='false', replacement="integer | 'x'")
    _, invalid = open_sample('invalid_position', ["local tablex = require 'pl.tablex'",
                                                "tablex.insertvalues({}, false, { 1 })"])
    errors = [(item['range']['start']['line'], item['code']) for item in invalid
              if item.get('severity', 1) <= 2 and not item.get('tags')]
    if errors != [(1, 'type-param-mismatch')]:
        raise ValueError(f'{name} invalid insertion position: {errors}')

    def empty_source(key, path, args='{}'):
        lines.extend([
            f'local {key} = {{ 1 }}',
            f'local {key}Result = {path}({key}, {args})',
            f'local {key}First = {key}[1]',
            f'local {key}Returned = {key}Result[1]',
        ])
        expected[key + 'First'] = '1'
        expected[key + 'Returned'] = '1'

    empty_source('unchanged', append)
    empty_source('positionedEmpty', append, '1, {}')
    empty_source('movedEmpty', 'tablex.move')
    lines.extend(["local tail = { 1 }", "tablex.icopy(tail, {})", "local cleared = tail[1]"])
    expected['cleared'] = 'integer | nil'

    copy('appended', append, 'src')
    lines.extend([
        "local original = src[1]",
        "local mixed = { 1 }",
        f"local merged = {append}(mixed, src)",
        "local mixedItem = mixed[1]",
        "local mixedOutput = merged[2]",
        f"local alias = {append}",
        "local records = {}",
        "local result = alias(records, {{ name = 'ok' }})",
        "local field = records[1].name",
        "local resultField = result[1].name",
        "local empty = {}",
        f"local stillEmpty = {append}(empty, {{}})",
        "local absent = empty[1]",
        "local alsoAbsent = stillEmpty[1]",
    ])
    expected.update(original="'red'", mixedItem='integer | ' + copied, mixedOutput='1 | ' + copied,
                    field="'ok'", resultField="'ok'", absent='nil', alsoAbsent='nil')
    query, issues = open_sample('bulk_arrays', lines)
    check_values(query, issues, lines, expected, name + ' bulk arrays')
