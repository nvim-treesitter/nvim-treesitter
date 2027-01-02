"=" @punctuation.delimiter

[
  "["
  "]"
] @punctuation.bracket

((section_name) @variable.builtin
  (#any-of? @variable.builtin
    "FileInfo" "FILEINFO" "fileinfo" "DeviceInfo" "DEVICEINFO" "deviceinfo" "DummyUsage"
    "DUMMYUSAGE" "dummyusage" "MandatoryObjects" "MANDATORYOBJECTS" "mandatoryobjects"
    "OptionalObjects" "OPTIONALOBJECTS" "optionalobjects"))

((section_name) @variable.builtin
  (#lua-match? @variable.builtin "^1"))

(section
  (section_name) @_name
  (#any-of? @_name "Comments" "COMMENTS" "comments")) @comment

(section
  (section_name) @_name
  (statement
    (key) @property)
  (#not-any-of? @_name "Comments" "COMMENTS" "comments"))

(section
  (section_name) @_name
  (statement
    (key) @_key
    (value) @string)
  (#any-of? @_key "ParameterName" "PARAMETERNAME" "parametername")
  (#not-any-of? @_name "Comments" "COMMENTS" "comments"))

(section
  (section_name) @_name
  (statement
    (key) @_key
    (value) @type)
  (#any-of? @_key
    "ObjectType" "OBJECTTYPE" "objecttype" "DataType" "DATATYPE" "datatype" "AccessType"
    "ACCESSTYPE" "accesstype")
  (#not-any-of? @_name "Comments" "COMMENTS" "comments"))

(section
  (section_name) @_name
  (statement
    (key) @_key
    (value) @attribute)
  (#any-of? @_key "PDOMapping" "PDOMAPPING" "pdomapping")
  (#not-any-of? @_name "Comments" "COMMENTS" "comments"))

(section
  (section_name) @_name
  (statement
    (key) @_key
    (value) @number)
  (#any-of? @_key
    "DefaultValue" "DEFAULTVALUE" "defaultvalue" "LowLimit" "LOWLIMIT" "lowlimit" "HighLimit"
    "HIGHLIMIT" "highlimit" "SubNumber" "SUBNUMBER" "subnumber")
  (#not-any-of? @_name "Comments" "COMMENTS" "comments"))
