if(WIN32)
  set(A 1)
elseif(APPLE)
  set(A 2)
else()
  foreach(f IN LISTS B)
    message(STATUS "a")
  endforeach()
endif()

function(add_thing name)
  target_sources(
    main
    PRIVATE
    a.c
  )
endfunction()
