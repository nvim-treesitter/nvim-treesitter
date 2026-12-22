export type Point = {
  x: number,
  y: number,
}

local function check(
  first: number,
  second: number
): boolean
  return first > 1 and second > 1
    or first == second and first ~= 0
end

local position = client
    and client.offset_encoding
  or 'default'

local names = vim
  .iter(values)
  :filter(function(value: string)
    return value ~= ''
  end)
  :totable()
