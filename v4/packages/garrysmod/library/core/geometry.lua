---@meta

---@class Vector
---@field x number
---@field y number
---@field z number
---@field [integer] number
---@operator unm: Vector
---@operator add(Vector): Vector
---@operator sub(Vector): Vector
---@operator mul(Vector): Vector
---@operator mul(number): Vector
---@operator div(Vector): Vector
---@operator div(number): Vector
local VectorMeta = {}

---@param other Vector
function VectorMeta:Add(other) end

---@return Angle
function VectorMeta:Angle() end

---@param up Vector
---@return Angle
function VectorMeta:AngleEx(up) end

---@param other Vector
---@return Vector
function VectorMeta:Cross(other) end

---@param point Vector
---@return number
function VectorMeta:DistToSqr(point) end

---@param point Vector
---@return number
function VectorMeta:Distance(point) end

---@param scale number
function VectorMeta:Div(scale) end

---@param other Vector
---@return number
function VectorMeta:Dot(other) end

---@param other Vector
---@return number
function VectorMeta:DotProduct(other) end

---@return Vector
function VectorMeta:GetNegated() end

---@return Vector
function VectorMeta:GetNormal() end

---@return Vector
function VectorMeta:GetNormalized() end

---@param other Vector
---@param tolerance number
---@return boolean
function VectorMeta:IsEqualTol(other, tolerance) end

---@return boolean
function VectorMeta:IsZero() end

---@return number
function VectorMeta:Length() end

---@return number
function VectorMeta:Length2D() end

---@return number
function VectorMeta:Length2DSqr() end

---@return number
function VectorMeta:LengthSqr() end

---@param other Vector
function VectorMeta:Max(other) end

---@param other Vector
function VectorMeta:Min(other) end

---@param scale number
function VectorMeta:Mul(scale) end

function VectorMeta:Negate() end

---@return number
function VectorMeta:Normalize() end

---@param min? number
---@param max? number
function VectorMeta:Random(min, max) end

---@param orientation Angle
function VectorMeta:Rotate(orientation) end

---@param other Vector
function VectorMeta:Set(other) end

---@param x number
---@param y number
---@param z number
function VectorMeta:SetUnpacked(x, y, z) end

---@param other Vector
function VectorMeta:Sub(other) end

---@return Color
function VectorMeta:ToColor() end

---@return {x:number,y:number,visible:boolean}
function VectorMeta:ToScreen() end

---@return number,number,number
function VectorMeta:Unpack() end

---@param mins Vector
---@param maxs Vector
---@return boolean
function VectorMeta:WithinAABox(mins, maxs) end

function VectorMeta:Zero() end

---@class Angle
---@field p number
---@field y number
---@field r number
---@field pitch number
---@field yaw number
---@field roll number
---@field [integer] number
---@operator unm: Angle
---@operator add(Angle): Angle
---@operator sub(Angle): Angle
---@operator mul(number): Angle
---@operator div(number): Angle
local AngleMeta = {}

---@param other Angle
function AngleMeta:Add(other) end

---@param scale number
function AngleMeta:Div(scale) end

---@return Vector
function AngleMeta:Forward() end

---@param other Angle
---@param tolerance number
---@return boolean
function AngleMeta:IsEqualTol(other, tolerance) end

---@return boolean
function AngleMeta:IsZero() end

---@param scale number
function AngleMeta:Mul(scale) end

function AngleMeta:Normalize() end

---@param min? number
---@param max? number
function AngleMeta:Random(min, max) end

---@return Vector
function AngleMeta:Right() end

---@param axis Vector
---@param degrees number
function AngleMeta:RotateAroundAxis(axis, degrees) end

---@param other Angle
function AngleMeta:Set(other) end

---@param pitch number
---@param yaw number
---@param roll number
function AngleMeta:SetUnpacked(pitch, yaw, roll) end

---@param other Angle
function AngleMeta:Sub(other) end

---@return number,number,number
function AngleMeta:Unpack() end

---@return Vector
function AngleMeta:Up() end

function AngleMeta:Zero() end

---@class Color
---@field r number
---@field g number
---@field b number
---@field a number
---@operator add(Color): Color
---@operator sub(Color): Color
---@operator mul(number): Color
---@operator mul(Color): Color
local ColorMeta = {}

---@param color Color
function ColorMeta:Add(color) end

---@param color Color
function ColorMeta:Sub(color) end

---@param scale number
function ColorMeta:Mul(scale) end

---@param color Color
function ColorMeta:Set(color) end

---@param r number
---@param g number
---@param b number
---@param a? number
function ColorMeta:SetUnpacked(r, g, b, a) end

---@return number,number,number
function ColorMeta:ToHSV() end

---@return number,number,number
function ColorMeta:ToHSL() end

---@return Vector
function ColorMeta:ToVector() end

---@return number,number,number,number
function ColorMeta:Unpack() end

---@class VMatrix
---@operator add(VMatrix): VMatrix
---@operator sub(VMatrix): VMatrix
---@operator mul(VMatrix): VMatrix
---@operator mul(Vector): Vector
local VMatrix = {}

---@return Angle
function VMatrix:GetAngles() end

---@param row number
---@param column number
---@return number
function VMatrix:GetField(row, column) end

---@return Vector
function VMatrix:GetForward() end

---@return VMatrix?
function VMatrix:GetInverse() end

---@return VMatrix
function VMatrix:GetInverseTR() end

---@return Vector
function VMatrix:GetRight() end

---@return Vector
function VMatrix:GetScale() end

---@return Vector
function VMatrix:GetTranslation() end

---@return Vector
function VMatrix:GetUp() end

function VMatrix:Identity() end

---@return boolean
function VMatrix:Invert() end

function VMatrix:InvertTR() end

---@return boolean
function VMatrix:IsIdentity() end

---@return boolean
function VMatrix:IsRotationMatrix() end

---@param other VMatrix
function VMatrix:Mul(other) end

---@param angles Angle
function VMatrix:Rotate(angles) end

---@param scale Vector
function VMatrix:Scale(scale) end

---@param other VMatrix
function VMatrix:Set(other) end

---@param angles Angle
function VMatrix:SetAngles(angles) end

---@param row number
---@param column number
---@param value number
function VMatrix:SetField(row, column, value) end

---@param forward Vector
function VMatrix:SetForward(forward) end

---@param right Vector
function VMatrix:SetRight(right) end

---@param scale Vector
function VMatrix:SetScale(scale) end

---@param position Vector
function VMatrix:SetTranslation(position) end

---@param up Vector
function VMatrix:SetUp(up) end

---@return number[][]
function VMatrix:ToTable() end

---@param delta Vector
function VMatrix:Translate(delta) end

---@return number,number,number,number,number,number,number,number,number,number,number,number,number,number,number,number
function VMatrix:Unpack() end

---@overload fun(value: Vector|string): Vector
---@param x? number
---@param y? number
---@param z? number
---@return Vector
function Vector(x, y, z) end

---@param minimum? number
---@param maximum? number
---@return Vector
function VectorRand(minimum, maximum) end

---@overload fun(value: Angle|string): Angle
---@param pitch? number
---@param yaw? number
---@param roll? number
---@return Angle
function Angle(pitch, yaw, roll) end

---@param minimum? number
---@param maximum? number
---@return Angle
function AngleRand(minimum, maximum) end

---@param r number
---@param g number
---@param b number
---@param a? number
---@return Color
function Color(r, g, b, a) end

---@param color Color
---@param alpha number
---@return Color
function ColorAlpha(color, alpha) end

---@param allowAlpha? boolean
---@return Color
function ColorRand(allowAlpha) end

---@param hue number
---@param saturation number
---@param value number
---@return Color
function HSVToColor(hue, saturation, value) end

---@param color Color
---@return number,number,number
function ColorToHSV(color) end

---@param hue number
---@param saturation number
---@param lightness number
---@return Color
function HSLToColor(hue, saturation, lightness) end

---@param color Color
---@return number,number,number
function ColorToHSL(color) end

---@param rows? number[][]|VMatrix
---@return VMatrix
function Matrix(rows) end

---@param fraction number
---@param from number
---@param to number
---@return number
function Lerp(fraction, from, to) end

---@param fraction number
---@param from Angle
---@param to Angle
---@return Angle
function LerpAngle(fraction, from, to) end

---@param fraction number
---@param from Vector
---@param to Vector
---@return Vector
function LerpVector(fraction, from, to) end

---@param position Vector
---@param angles Angle
---@param origin Vector
---@param orientation Angle
---@return Vector,Angle
function LocalToWorld(position, angles, origin, orientation) end

---@param position Vector
---@param angles Angle
---@param origin Vector
---@param orientation Angle
---@return Vector,Angle
function WorldToLocal(position, angles, origin, orientation) end

---@param mins Vector
---@param maxs Vector
function OrderVectors(mins, maxs) end
