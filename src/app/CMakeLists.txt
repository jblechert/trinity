# SPDX-FileCopyrightText: 2018 Volker Krause <vkrause@kde.org>
# SPDX-License-Identifier: BSD-3-Clause

# localized turn-by-turn instructions, in KPublicTransport since 27.04
# checked again on every configure run, the result would be cached otherwise and miss a KPublicTransport
# updated in the same prefix, which is how Craft builds it
include(CheckCXXSourceCompiles)
unset(HAVE_KPUBLICTRANSPORT_NAVIGATION_INSTRUCTIONS CACHE)
set(CMAKE_REQUIRED_LIBRARIES KPublicTransport)
set(CMAKE_REQUIRED_FLAGS "-std=c++20")
check_cxx_source_compiles("#include <KPublicTransport/Path>
int main() { return KPublicTransport::PathSection().instruction().size(); }" HAVE_KPUBLICTRANSPORT_NAVIGATION_INSTRUCTIONS)
unset(CMAKE_REQUIRED_LIBRARIES)
unset(CMAKE_REQUIRED_FLAGS)
configure_file(${CMAKE_CURRENT_SOURCE_DIR}/config-itinerary.h.cmake ${CMAKE_CURRENT_BINARY_DIR}/config-itinerary.h)
configure_file(${CMAKE_CURRENT_SOURCE_DIR}/itinerary_version_detailed.h.cmake ${CMAKE_CURRENT_BINARY_DIR}/itinerary_version_detailed.h)

add_library(itinerary STATIC)
target_sources(itinerary PRIVATE
    applicationcontroller.cpp
    calendarhelper.cpp
    clipboard.cpp
    costaccumulator.cpp
    countrysubdivisionmodel.cpp
    datetimehelper.cpp
    documentmanager.cpp
    documentsmodel.cpp
    downloadjob.cpp
    favoritelocationmodel.cpp
    filehelper.cpp
    genericpkpass.cpp
    gpxexport.cpp
    healthcertificatemanager.cpp
    importcontroller.cpp
    importexport.cpp
    intenthandler.cpp
    journeyrequesthistorymodel.cpp
    speechoutput.cpp
    ticketvaliditymanager.cpp
    walkingnavigationcontroller.cpp
    markedroutecontroller.cpp
    journeysectionmodel.cpp
    json.cpp
    jsonio.cpp
    kdeconnect.cpp
    livedata.cpp
    livedatamanager.cpp
    localizer.cpp
    locationhelper.cpp
    locationinformation.cpp
    mapdownloadmanager.cpp
    matrixcontroller.cpp
    matrixsynccontent.cpp
    matrixsyncinboundstatequeue.cpp
    matrixsyncoutboundstatequeue.cpp
    matrixsyncstateevent.cpp
    navigationcontroller.cpp
    nominatimimportjob.cpp
    notificationhelper.cpp
    onlineticketimporter.cpp
    onlineticketretrievaljob.cpp
    osmimportjob.cpp
    passmanager.cpp
    placecategories.cpp
    pkpassimageprovider.cpp
    pkpassmanager.cpp
    publictransport.cpp
    publictransportmatcher.cpp
    qmlsingletons.h
    reservationhelper.cpp
    reservationmanager.cpp
    reservationonlinepostprocessor.cpp
    scamwarningmanager.cpp
    settings.cpp
    statisticsmodel.cpp
    statisticstimerangemodel.cpp
    tickettokenmodel.cpp
    timelinedelegatecontroller.cpp
    timelineelement.cpp
    timelinemodel.cpp
    timelinesectiondelegatecontroller.cpp
    traewellingcontroller.cpp
    transfer.cpp
    transferdelegatecontroller.cpp
    transfermanager.cpp
    tripgroup.cpp
    tripgroupcontroller.cpp
    tripgroupfilterproxymodel.cpp
    tripgrouplocationmodel.cpp
    tripgroupmanager.cpp
    tripgroupmapmodel.cpp
    tripgroupmodel.cpp
    tripgroupsplitmodel.cpp
    util.cpp
    weatherforecastmodel.cpp
    weatherinformation.cpp
)

ecm_add_qml_module(itinerary GENERATE_PLUGIN_SOURCE
    URI org.kde.itinerary
    IMPORTS
        org.kde.itinerary.weather
        org.kde.itinerary.matrix
        org.kde.solidextras
    QML_FILES
        Main.qml
        AboutPage.qml
        ActionsCard.qml
        AlternativeJourneyPage.qml
        BarcodeContainer.qml
        BarcodeScanModeController.qml
        BarcodeScanModeButton.qml
        BarcodeScannerPage.qml
        BoatDelegate.qml
        BoatEditor.qml
        BoatPage.qml
        BookingCard.qml
        BookingEditorCard.qml
        BusDelegate.qml
        BusEditor.qml
        BusPage.qml
        CardPageTitle.qml
        CalendarSelectionDialog.qml
        CarRentalDelegate.qml
        CarRentalPage.qml
        ContactCard.qml
        ContactEditorCard.qml
        CountryComboBoxDelegate.qml
        CurrencyConverterDelegate.qml
        DepartureQueryPage.qml
        DetailsPage.qml
        DevelopmentModePage.qml
        DocumentsCard.qml
        EditorPage.qml
        EventDelegate.qml
        EventEditor.qml
        EventPage.qml
        ExportMenuDialog.qml
        FavoriteLocationPage.qml
        FlightDelegate.qml
        FlightEditor.qml
        FlightPage.qml
        FormDateTimeEditDelegate.qml
        FormPlaceDelegate.qml
        FormPlaceEditorDelegate.qml
        FormPlatformDelegate.qml
        FormPriceDelegate.qml
        FormPriceEditDelegate.qml
        GenericPkPassPage.qml
        HealthCertificateBarcode.qml
        HealthCertificateRecovery.qml
        HealthCertificatePage.qml
        HealthCertificateTest.qml
        HealthCertificateVaccination.qml
        HotelDelegate.qml
        HotelEditor.qml
        HotelPage.qml
        ImportAction.qml
        ImportPage.qml
        IndoorMapGateSheet.qml
        IndoorMapInfoSheet.qml
        IndoorMapPage.qml
        IntermediateStopSelector.qml
        JourneyDelegateHeader.qml
        JourneyFilterPage.qml
        JourneyPathPage.qml
        JourneyRequestPage.qml
        JourneyQueryPage.qml
        JourneySectionDelegate.qml
        JourneySectionMapView.qml
        JourneySectionView.qml
        JourneySectionPage.qml
        JourneySectionStopDelegate.qml
        JourneySectionStopDelegateLineSegment.qml
        JourneySummaryDelegate.qml
        JourneyTimelineView.qml
        LiveStatusPage.qml
        LocationInfoDelegate.qml
        LocationPicker.qml
        MapCircle.qml
        MapPin.qml
        MapStopoverInfoSheetDrawer.qml
        MapJourneyGeometry.qml
        MapJourneyPane.qml
        MapPage.qml
        MapPlaceDelegate.qml
        MapPlaceLookup.qml
        MapPlaceSearch.qml
        MapPlaceSheet.qml
        MapSearchPane.qml
        MapSearchResultDelegate.qml
        MapStopSheet.qml
        MapView.qml
        MatrixRoomSelectionSheet.qml
        MatrixKeyVerificationPage.qml
        NavigationBar.qml
        MyDataPage.qml
        OnlineImportPage.qml
        PassPage.qml
        PassDelegate.qml
        PkPassPage.qml
        ProgramMembershipCard.qml
        ProgramMembershipEditorCard.qml
        ProgramMembershipEditor.qml
        ProgramMembershipPage.qml
        PublicTransportPage.qml
        ReservationDeletionDialog.qml
        ReservationDocumentsCard.qml
        RestaurantDelegate.qml
        RestaurantEditor.qml
        RestaurantPage.qml
        ScamWarningFormDelegate.qml
        ScrollableDetailsPage.qml
        SeatRowFormCard.qml
        SettingsPage.qml
        SheetDrawer.qml
        StatisticsDelegate.qml
        StatisticsPage.qml
        StopoverDetailsPage.qml
        StopoverInformationSheet.qml
        StopPickerPage.qml
        TicketEditor.qml
        TicketPage.qml
        TicketQuickView.qml
        TicketsPage.qml
        WalkingNavigationPage.qml
        ElevationProfile.qml
        TicketTokenDelegate.qml
        TicketTokenEditorCard.qml
        TimelineDelegateArrivalLayout.qml
        TimelineDelegate.qml
        TimelineDelegateDepartureLayout.qml
        TimelineDelegateIntermediateStopsButton.qml
        TimelineDelegateIntermediateStopsView.qml
        TimelineDelegateSeatRow.qml
        TimelineDelegateSeatRowLabel.qml
        TimelineSectionDelegate.qml
        TouristAttractionDelegate.qml
        TouristAttractionPage.qml
        TrainDelegate.qml
        TrainEditor.qml
        TrainPage.qml
        TransferDelegate.qml
        TransferPage.qml
        TripGroupDelegate.qml
        TripGroupEditorDialog.qml
        TripGroupMapPage.qml
        TripGroupMergeDialog.qml
        TripGroupPage.qml
        TripGroupSelectorCard.qml
        TripGroupSelectorDialog.qml
        TripGroupSplitPage.qml
        TripGroupsPage.qml
        VehicleLayoutPage.qml
        VehicleSectionDialog.qml
        VerticalNavigationButton.qml
        WeatherForecastDelegate.qml
        WeatherForecastPage.qml
        WelcomePage.qml

        onlineimport/db.qml
        onlineimport/sncf.qml
)
ecm_target_qml_sources(itinerary
    PRIVATE
    PATH pkpass
    SOURCES
        pkpass/AuxiliaryFieldsGrid.qml
        pkpass/BackFields.qml
        pkpass/Barcode.qml
        pkpass/BoardingPass.qml
        pkpass/EventTicket.qml
        pkpass/EventTicketHeader.qml
        pkpass/FieldLabel.qml
        pkpass/FieldValue.qml
        pkpass/GenericPass.qml
        pkpass/GenericPassBackground.qml
        pkpass/GenericPassHeader.qml
        pkpass/PosterEventTicket.qml
        pkpass/PosterEventTicketHeader.qml
        pkpass/PosterEventTicketFooter.qml
        pkpass/PosterEventTicketSeatRow.qml
        pkpass/SecondaryFieldsRow.qml
)

ecm_qt_declare_logging_category(itinerary
    HEADER logging.h
    IDENTIFIER Log
    CATEGORY_NAME org.kde.itinerary
    DESCRIPTION "KDE Itinerary app"
    EXPORT ITINERARY
)

target_link_libraries(itinerary PUBLIC
    itinerary-weather
    itinerary-weatherplugin
    SolidExtras
    GpxIo
    KPublicTransport
    KPublicTransportOnboard
    KOSMIndoorMap
    KPim6::Itinerary
    KPim6::PkPass
    KF6::Mime
    KF6::CalendarCore
    KF6::I18n
    KF6::I18nLocaleData
    KF6::Contacts
    KF6::CoreAddons
    KF6::Notifications
    KF6::Holidays
    KF6::UnitConversion
    Qt::Network
    Qt::Quick
    Qt::Positioning
    QCoro6::Core
    QCoro6::Network
PRIVATE
    Qt::CorePrivate
    Qt6Keychain::Qt6Keychain
)

if (QMapLibre_FOUND)
    target_link_libraries(itinerary PUBLIC
        QMapLibre::Core
        QMapLibre::Location
)
endif()

if (HAVE_MATRIX)
    target_link_libraries(itinerary PUBLIC KMatrix)
endif()

if (TARGET KHealthCertificate)
    target_link_libraries(itinerary PRIVATE KHealthCertificate)
endif()

add_executable(itinerary-app)
target_sources(itinerary-app PRIVATE
    main.cpp
    developmentmodecontroller.cpp
    factory.cpp
    migrator.cpp
    notificationconfigcontroller.cpp
    notifyrc.qrc
    unitconversion.cpp

    images/images.qrc
)

target_include_directories(itinerary-app PRIVATE ${CMAKE_BINARY_DIR})
target_link_libraries(itinerary-app PRIVATE
    itinerary
    itineraryplugin
    KF6::I18nQml
    Qt::QuickControls2
    KMatrixplugin
)
if(TARGET KCalendarCoreExtras)
    target_link_libraries(itinerary-app PRIVATE KCalendarCoreExtras)
endif()

# icons that need to be bundled on platforms without an icon theme
set(ITINERARY_ICONS
    ${KIRIGAMI_ADDONS_ICONS}
    ${KPUBLICTRANSPORT_ICONS}

    applications-development-symbolic
    application-pdf
    arrow-down
    arrow-left
    arrow-right
    arrow-up
    audio-volume-high
    audio-volume-muted
    backup
    bookmarks
    call-start
    channel-insecure-symbolic
    channel-secure-symbolic
    checkmark
    clock
    cloud-upload
    crosshairs
    cross-shape
    dialog-cancel
    dialog-close
    dialog-warning-symbolic
    dialog-error-symbolic
    dialog-ok
    document-edit
    document-export-symbolic
    document-import-symbolic
    document-open
    document-save
    document-save-as-symbolic
    documentinfo
    donate-symbolic
    download
    edit-copy-symbolic
    edit-cut
    edit-delete
    edit-download
    edit-paste
    edit-rename
    emblem-important
    emblem-shared-symbolic
    filter-symbolic
    flag
    flashlight-off
    flashlight-on
    folder-documents-symbolic
    format-list-unordered
    globe-symbolic
    go-down-symbolic
    go-home-symbolic
    go-next-symbolic
    go-up-symbolic
    help-about-symbolic
    help-contents
    license
    list-add
    mail-attachment-symbolic
    mail-message-new
    map-globe
    map-gnomonic
    map-symbolic
    mark-location-symbolic
    media-playback-playing
    media-playback-start
    media-playback-stop
    meeting-attending
    merge
    message-rfc822
    network-disconnect-symbolic
    notifications
    question
    raindrop
    reverse
    search
    security-high
    security-medium-symbolic
    security-low
    settings-configure
    speedometer
    split
    temperature-cold
    temperature-normal
    temperature-warm
    tools-report-bug-symbolic
    view-barcode-qr
    view-calendar
    view-calendar-day
    view-currency-list
    view-financial-account-cash-symbolic
    view-list-details
    view-refresh
    view-statistics-symbolic
    wallet-open
    window-close-symbolic
    exchange-positions
    arrow-up
    internet-services
    zoom-in-symbolic
    zoom-out-symbolic
    zoom-fit-best

    weather-clear
    weather-clear-wind
    weather-clear-night
    weather-clear-wind-night
    weather-few-clouds
    weather-few-clouds-wind
    weather-few-clouds-night
    weather-few-clouds-wind-night
    weather-clouds
    weather-clouds-wind
    weather-clouds-night
    weather-clouds-wind-night
    weather-showers-day
    weather-showers-night
    weather-showers-scattered-day
    weather-showers-scattered-night
    weather-snow-scattered-day
    weather-snow-scattered-night
    weather-storm-day
    weather-storm-night
    weather-many-clouds
    weather-many-clouds-wind
    weather-fog
    weather-showers
    weather-showers-scattered
    weather-hail
    weather-snow
    weather-snow-scattered
    weather-storm
)

if (ANDROID)
    target_link_libraries(itinerary PUBLIC KAndroidExtras PRIVATE Qt::CorePrivate)
    # explicitly add runtime dependencies and transitive link dependencies,
    # so androiddeployqt picks them up
    target_link_libraries(itinerary-app PRIVATE
        KF6::Archive
        KF6::ColorScheme
        KF6::Kirigami
        Qt::Svg
        Qt::CorePrivate
        KF6::Prison
        OpenSSL::SSL
    )

    kirigami_package_breeze_icons(ICONS ${ITINERARY_ICONS})

    ecm_add_android_apk(itinerary-app ANDROID_DIR ${CMAKE_CURRENT_SOURCE_DIR}/android)
    install(FILES sc-apps-org.kde.itinerary.svg  DESTINATION ${KDE_INSTALL_QMLDIR}/org/kde/kirigami/breeze-internal/icons/ RENAME org.kde.itinerary.svg)
elseif (IOS)
    # everything is linked statically on iOS, so runtime dependencies have to be linked explicitly
    target_link_libraries(itinerary-app PRIVATE
        KF6::Archive
        KF6::ColorScheme
        KF6::Kirigami
        KF6::Prison
        Qt::Svg
        # the Kirigami theme of the Breeze style, a static plugin found by Kirigami when linked
        org.kde.breeze
    )

    kirigami_package_breeze_icons(TARGET itinerary-app ICONS ${ITINERARY_ICONS})
    set_source_files_properties(sc-apps-org.kde.itinerary.svg PROPERTIES QT_RESOURCE_ALIAS org.kde.itinerary.svg)
    qt_add_resources(itinerary-app "itinerary-app-icon"
        PREFIX "/qt/qml/org/kde/kirigami/breeze-internal/icons"
        FILES sc-apps-org.kde.itinerary.svg
    )

    set(ITINERARY_IOS_BUNDLE_IDENTIFIER "at.blechert.trinity" CACHE STRING "Bundle identifier of the iOS app")
    set(ITINERARY_IOS_DISPLAY_NAME "Trinity" CACHE STRING "Name of the iOS app shown on the home screen")
    # the platform in Info.plist, the simulator (and services like Appetize) refuse apps built for devices
    if (CMAKE_OSX_SYSROOT MATCHES "[Ss]imulator")
        set(ITINERARY_IOS_PLATFORM "iPhoneSimulator")
    else()
        set(ITINERARY_IOS_PLATFORM "iPhoneOS")
    endif()
    set_target_properties(itinerary-app PROPERTIES
        OUTPUT_NAME "itinerary"
        MACOSX_BUNDLE TRUE
        MACOSX_BUNDLE_INFO_PLIST "${CMAKE_CURRENT_SOURCE_DIR}/ios/Info.plist.in"
        MACOSX_BUNDLE_GUI_IDENTIFIER "${ITINERARY_IOS_BUNDLE_IDENTIFIER}"
        MACOSX_BUNDLE_BUNDLE_NAME "itinerary"
        MACOSX_BUNDLE_BUNDLE_VERSION "${ITINERARY_VERSION}"
        MACOSX_BUNDLE_SHORT_VERSION_STRING "${ITINERARY_VERSION}"
        XCODE_ATTRIBUTE_PRODUCT_BUNDLE_IDENTIFIER "${ITINERARY_IOS_BUNDLE_IDENTIFIER}"
    )
else ()
    target_link_libraries(itinerary PRIVATE Qt::Positioning Qt::DBus Qt::Widgets)
    target_link_libraries(itinerary-app PRIVATE
        KF6::DBusAddons
        KF6::WindowSystem
        Qt::Widgets
    )
    set_target_properties(itinerary-app PROPERTIES OUTPUT_NAME "itinerary")
    ecm_install_icons(ICONS sc-apps-org.kde.itinerary.svg DESTINATION ${KDE_INSTALL_ICONDIR})
endif()
if (TARGET KF6::Crash)
    target_link_libraries(itinerary-app PRIVATE KF6::Crash)
endif()

install(TARGETS itinerary-app ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})
if (NOT ANDROID AND NOT IOS)
    install(PROGRAMS org.kde.itinerary.desktop DESTINATION ${KDE_INSTALL_APPDIR})
    install(FILES org.kde.itinerary.appdata.xml DESTINATION ${KDE_INSTALL_METAINFODIR})
    install(FILES itinerary.notifyrc DESTINATION ${KDE_INSTALL_KNOTIFYRCDIR})
endif()

if (IOS)
    # let the QML import scanner find the QML modules of the dependencies, to link their static plugins
    foreach(_prefix ${CMAKE_PREFIX_PATH})
        if (IS_DIRECTORY "${_prefix}/${KDE_INSTALL_QMLDIR}")
            set_property(TARGET itinerary-app APPEND PROPERTY QT_QML_IMPORT_PATH "${_prefix}/${KDE_INSTALL_QMLDIR}")
        endif()
    endforeach()
    # QML debugging and profiling services are not wanted in the app, and Qt Multimedia's
    # FFmpeg backend would need FFmpeg, the native AVFoundation one is used instead
    qt_import_plugins(itinerary-app
        EXCLUDE_BY_TYPE qmltooling
        EXCLUDE Qt6::QFFmpegMediaPlugin
    )
    # Info.plist, launch screen and importing the static QML plugins
    qt_finalize_target(itinerary-app)
endif()
