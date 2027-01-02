local range = vim.treesitter.get_range(
  node,
  bufnr,
  metadata
)
local is_unfinished_node = node:has_error()
  or node:missing()
    and not node:named()
local message = 'unexpected '
  .. node:type()
  .. ' in line '
  .. tostring(row)
  .. ' of the buffer'
local position = client
    and client.offset_encoding
  or vim.o.encoding
  or 'default'
first_value, second_value =
  first_function(first_value),
  second_function(second_value)

local M = {
  name = first_name ~= ''
      and first_name
    or second_name
    or 'default name',
  callback = function(value)
    return value
  end,
}

local names = vim
  .iter(vim.api.nvim_list_bufs())
  :filter(function(buf)
    return vim.api.nvim_buf_is_loaded(
      buf
    )
  end)
  :map(vim.api.nvim_buf_get_name)
  :totable()

function M.check(
  first_argument,
  second_argument,
  third_argument
)
  if
    first_argument == nil
      and second_argument == nil
    or third_argument == nil
      and first_argument
  then
    M.values[first_argument] =
      second_argument
  elseif
    first_argument.long_name > 1
    and second_argument.long_name > 1
  then
    M.report(
      'the first argument is '
        .. first_argument
        .. ' and not '
        .. second_argument,
      1
    )
  else
    M.report(
      first_argument
          and 'some long text'
        or 'other text'
    )
  end

  for index, current_value in
    vim
      .iter(first_argument.values)
      :rev()
      :enumerate()
  do
    print(index, current_value)
  end

  while
    first_argument.long_name > 1
    and second_argument.long_name > 1
  do
    first_argument = first_argument.next
  end

  return first_argument.long_name > 1
    and (
      second_argument.long_name > 1
      or third_argument
    )
end

return M
