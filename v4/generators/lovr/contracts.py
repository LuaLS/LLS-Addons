"""Version-specific call and return contracts for LÖVR 0.19."""

import re

INDIRECT = {
    'Model.meshes', 'Object.release', 'Object.type', 'event.poll', 'task.poll',
    'math.mat4', 'math.newQuat', 'math.newVec2', 'math.newVec3', 'math.newVec4',
    'math.quat', 'math.vec2', 'math.vec3', 'math.vec4',
}

EXTRA = {
    'filesystem.getBundlePath': ('', '...([string,string?]|[nil,nil])'),
    'filesystem.setSource': ('source:string', ''),
    'graphics.initialize': ('', ''),
    'graphics.isInitialized': ('', 'boolean'),
    'system.openConsole': ('', ''),
    'Pass.monkey': ('transform:Mat4', ''),
}

OPTIONAL = {
    'callbacks.filechanged.oldpath', 'callbacks.log.tag',
    'File.read.bytes', 'Pass.getViewPose.invert', 'vector.angle.axis', 'World.setCallbacks.callbacks',
}
PARAMETER = {
    'callbacks.filechanged.oldpath': 'string|nil',
    'callbacks.log.tag': 'string|nil',
    'graphics.newTexture.image': 'Image',
    'graphics.newTexture.images': '(string|Blob|Image)[]',
    'World.raycast.callback': 'Lovr.CastCallback',
    'World.shapecast.callback': 'Lovr.CastCallback',
    'World.overlapShape.callback': 'Lovr.OverlapCallback',
    'World.queryBox.callback': 'fun(collider:Collider):boolean?',
    'World.querySphere.callback': 'fun(collider:Collider):boolean?',
    'World.newTerrainCollider.callback': 'fun(x:number,z:number):number',
    'physics.newTerrainShape.callback': 'fun(x:number,z:number):number',
}

ALIASES = [
    '---@alias Lovr.CastCallback fun(collider:Collider, shape:Shape, x:number, y:number, z:number, nx:number, ny:number, nz:number, triangle:number?, fraction:number):number?',
    '---@alias Lovr.OverlapCallback fun(collider:Collider, shape:Shape, x:number, y:number, z:number, nx:number, ny:number, nz:number, triangle:number?):boolean?',
]
MAYBE = {
    'callbacks.mirror',
    'File.tell', 'filesystem.getAppdataDirectory', 'filesystem.getExecutablePath',
    'filesystem.getIdentity', 'filesystem.getSource', 'filesystem.getUserDirectory',
    'filesystem.getWorkingDirectory', 'filesystem.getRealDirectory', 'filesystem.getDirectoryItems',
    'Mesh.getVertices', 'Mesh.getIndices', 'Collider.getShape', 'Shader.getBufferFormat',
    'Buffer.getLength', 'Buffer.getStride', 'Buffer.getFormat', 'Readback.getData',
    'Thread.getError', 'AudioStream.getChannelLayout', 'Sound.getChannelLayout',
    'headset.getDriver', 'headset.getName', 'headset.getRefreshRate', 'headset.getRefreshRates',
    'HingeJoint.getMotorMode', 'SliderJoint.getMotorMode', 'Layer.getOrigin',
}
for owner in ('Model', 'ModelData'):
    for name in ('getMaterialName', 'getAnimationName', 'getBlendShapeName', 'getMeshBlendShapeName',
                 'getNodeName', 'getNodeChild', 'getNodeSibling', 'getNodeParent', 'getNodeMesh',
                 'getMeshMaterial', 'getMetadata'):
        MAYBE.add(owner + '.' + name)
MAYBE.add('ModelData.getNodeSkin')


def optional(kind):
    if kind.endswith('?') or 'nil' in kind.split('|') or kind in ('nil', 'any'):
        return kind
    if '|' in kind:
        return kind + '|nil'
    return kind + '?'


def translate(text):
    text = text.replace(' ', '').replace('*', 'any').replace('lightuserdata', 'userdata')
    while '{' in text:
        def as_array(match):
            kind = match[1]
            return ('(' + kind + ')' if '|' in kind else kind) + '[]'
        text, count = re.subn(r'\{([^{}]*)\}', as_array, text)
        if not count:
            raise ValueError('Invalid type: ' + text)
    return text


def tuple_result(success, failure):
    return '...([' + ','.join(success) + ']|[' + ','.join(failure) + '])'


def returns(key, body, types, params):
    if 'luax_pushsuccess(' in body:
        return tuple_result(['true'], ['false', 'string'])
    if key == 'File.read':
        return tuple_result(['string', 'number'], ['nil', 'string'])
    if 'luax_pushnilerror(' in body or key in ('File.getSize', 'filesystem.load'):
        return tuple_result([types[0].split('|')[0]], ['nil', 'string'])
    if key in ('World.raycast', 'World.shapecast', 'World.overlapShape'):
        if 'callback' in params:
            return ''
        hit = ['Collider', 'Shape'] + ['number'] * 6 + ['number?']
        if key != 'World.overlapShape':
            hit.append('number')
        return tuple_result(hit, ['nil'] * len(hit))
    if key in ('World.queryBox', 'World.querySphere'):
        return '' if 'callback' in params else 'Collider?'
    if key in ('headset.getViewPose', 'headset.getViewAngles', 'Mesh.getBoundingBox'):
        return tuple_result(['number'] * len(types), ['nil'] * len(types))
    if key == 'graphics.compileShader':
        return 'Blob, Blob' if 'fragment' in params else 'Blob'
    if key in MAYBE and types:
        types[0] = optional(types[0])
    return ', '.join(types)


def adapt(key, signatures):
    if key == 'callbacks.quit':
        return [([('code?', 'number|nil')], 'boolean?')]
    if key in ('math.vec2', 'math.vec3', 'math.vec4', 'math.newVec2', 'math.newVec3', 'math.newVec4'):
        return [([('x?', 'number'), ('y?', 'number'), ('z?', 'number')], 'vector'),
                ([('v', 'vector')], 'vector')]
    if key in ('math.quat', 'math.newQuat'):
        return [([], 'quaternion'), ([('q', 'quaternion')], 'quaternion'),
                ([(name, 'number') for name in ('angle', 'ax', 'ay', 'az')], 'quaternion')]
    if key in ('World.raycast', 'World.shapecast', 'World.overlapShape', 'World.querySphere', 'World.queryBox'):
        signatures.sort(key=lambda entry: not entry[1])
    return signatures
