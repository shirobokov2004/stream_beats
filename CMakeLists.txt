cmake_minimum_required(VERSION 3.16)

project(StreamBeats VERSION 1.0 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.4 REQUIRED COMPONENTS Quick QuickControls2 Multimedia)

qt_standard_project_setup()

qt_add_executable(appStreamBeats
    src/main.cpp
)

set_source_files_properties(qml/Theme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(appStreamBeats
    URI StreamBeats
    VERSION 1.0
    RESOURCE_PREFIX "/qt/qml"
    QML_FILES
        qml/Main.qml
        qml/Theme.qml
        qml/components/AppIcon.qml
        qml/components/CoverArt.qml
        qml/components/AccentButton.qml
        qml/components/IconButton.qml
        qml/components/PillButton.qml
        qml/components/SectionHeader.qml
        qml/components/Sidebar.qml
        qml/components/NavItem.qml
        qml/components/BottomNav.qml
        qml/components/PlaylistCard.qml
        qml/components/QuickTile.qml
        qml/components/GenreCard.qml
        qml/components/TrackRow.qml
        qml/components/ToggleSwitch.qml
        qml/components/ThemedSlider.qml
        qml/components/ThemedComboBox.qml
        qml/components/SettingsRow.qml
        qml/player/PlayerBar.qml
        qml/player/MiniPlayer.qml
        qml/player/NowPlayingScreen.qml
        qml/screens/HomePage.qml
        qml/screens/SearchPage.qml
        qml/screens/LibraryPage.qml
        qml/screens/PlaylistPage.qml
        qml/screens/ArtistPage.qml
        qml/screens/SettingsPage.qml
    SOURCES
        src/types/Track.h
        src/types/Playlist.h
        src/types/Artist.h
        src/util/Format.h
        src/settings/Settings.h
        src/settings/Settings.cpp
        src/mockdata/MockData.h
        src/mockdata/MockData.cpp
        src/models/TrackModel.h
        src/models/TrackModel.cpp
        src/models/PlaylistModel.h
        src/models/PlaylistModel.cpp
        src/models/AlbumModel.h
        src/models/AlbumModel.cpp
        src/models/ArtistModel.h
        src/models/ArtistModel.cpp
        src/models/GenreModel.h
        src/models/GenreModel.cpp
        src/controllers/PlayerController.h
        src/controllers/PlayerController.cpp
        src/controllers/HomeController.h
        src/controllers/HomeController.cpp
        src/controllers/SearchController.h
        src/controllers/SearchController.cpp
        src/controllers/LibraryController.h
        src/controllers/LibraryController.cpp
        src/controllers/PlaylistController.h
        src/controllers/PlaylistController.cpp
        src/controllers/ArtistController.h
        src/controllers/ArtistController.cpp
)

file(GLOB STREAMBEATS_ICON_FILES CONFIGURE_DEPENDS assets/icons/*.svg)
file(GLOB STREAMBEATS_IMAGE_FILES CONFIGURE_DEPENDS assets/images/*.svg)

qt_add_resources(appStreamBeats "streambeats_assets"
    PREFIX "/assets"
    BASE "assets"
    FILES
        assets/fonts/Manrope.ttf
        ${STREAMBEATS_ICON_FILES}
        ${STREAMBEATS_IMAGE_FILES}
)

set_target_properties(appStreamBeats PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_include_directories(appStreamBeats
    PRIVATE
        src
        src/types
        src/models
        src/controllers
        src/settings
        src/mockdata
        src/util
)

target_link_libraries(appStreamBeats
    PRIVATE
        Qt6::Quick
        Qt6::QuickControls2
        Qt6::Multimedia
)

include(GNUInstallDirs)
install(TARGETS appStreamBeats
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
