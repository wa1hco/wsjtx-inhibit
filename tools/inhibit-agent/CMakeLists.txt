# inhibit-agent — production KEY (CTS) -> localhost/LAN TX Inhibit hold.
# CLI for scripting; GUI for operators. Linux and Windows.

set (INHIBIT_AGENT_CORE
  agent.cpp
  agent.hpp
  keying_monitor.hpp
  ${CMAKE_SOURCE_DIR}/Network/NetworkMessage.cpp
  )

add_executable (inhibit-agent
  main_cli.cpp
  ${INHIBIT_AGENT_CORE}
  )
target_include_directories (inhibit-agent PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${CMAKE_SOURCE_DIR}
  )
target_link_libraries (inhibit-agent ${WSJT_QT_PACKAGE}::Core ${WSJT_QT_PACKAGE}::Network ${WSJT_QT_PACKAGE}::SerialPort)
wsjt_enable_qt_automoc (inhibit-agent)
if (WIN32)
  set_target_properties (inhibit-agent PROPERTIES WIN32_EXECUTABLE OFF)
endif ()
set_target_properties (inhibit-agent PROPERTIES
  RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}
  )

add_executable (inhibit-agent-gui
  main_gui.cpp
  ${INHIBIT_AGENT_CORE}
  )
target_include_directories (inhibit-agent-gui PRIVATE
  ${CMAKE_CURRENT_SOURCE_DIR}
  ${CMAKE_SOURCE_DIR}
  )
target_link_libraries (inhibit-agent-gui PRIVATE ${WSJT_QT_PACKAGE}::Widgets ${WSJT_QT_PACKAGE}::Network ${WSJT_QT_PACKAGE}::SerialPort)
wsjt_qt_link_gui_entrypoint (inhibit-agent-gui)
wsjt_enable_qt_automoc (inhibit-agent-gui)
if (WIN32)
  set_target_properties (inhibit-agent-gui PROPERTIES WIN32_EXECUTABLE ON)
endif ()
set_target_properties (inhibit-agent-gui PROPERTIES
  RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}
  )

install (TARGETS inhibit-agent inhibit-agent-gui
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT runtime
  BUNDLE DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT runtime
  )
