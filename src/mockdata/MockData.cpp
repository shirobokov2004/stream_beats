#include "MockData.h"

namespace {

const QString kCoverChill = QStringLiteral("qrc:/assets/images/cover-chill.svg");
const QString kCoverWorkout = QStringLiteral("qrc:/assets/images/cover-workout.svg");
const QString kCoverFocus = QStringLiteral("qrc:/assets/images/cover-focus.svg");
const QString kCoverNightDrive = QStringLiteral("qrc:/assets/images/cover-nightdrive.svg");
const QString kCoverRelease1 = QStringLiteral("qrc:/assets/images/cover-release-1.svg");
const QString kCoverRelease2 = QStringLiteral("qrc:/assets/images/cover-release-2.svg");
const QString kCoverRelease3 = QStringLiteral("qrc:/assets/images/cover-release-3.svg");
const QString kCoverRelease4 = QStringLiteral("qrc:/assets/images/cover-release-4.svg");
const QString kArtistLuna = QStringLiteral("qrc:/assets/images/artist-luna-eclipse.svg");
const QString kArtistAzure = QStringLiteral("qrc:/assets/images/artist-azure-sky.svg");

QVector<Track> buildTracks() {
    return {
        {QStringLiteral("t1"), QStringLiteral("Grave"), QStringLiteral("Luna Eclipse"), QStringLiteral("Lunar Phases"), 225000, kCoverRelease1, QUrl("http://localhost:8080/stream/1nonly - Grave.mp3")},
        {QStringLiteral("t2"), QStringLiteral("Ocean Breeze"), QStringLiteral("Azure Sky"), QStringLiteral("Horizon"), 242000, kCoverRelease2, QUrl("http://localhost:8080/stream/l039one-rezhim-plejjoff.mp3")},
        {QStringLiteral("t3"), QStringLiteral("Sunset Boulevard"), QStringLiteral("Azure Sky"), QStringLiteral("Horizon"), 208000, kCoverRelease2, QUrl("http://localhost:8080/stream/lenivyjj-king-ne-dlja-menja.mp3")},
        {QStringLiteral("t4"), QStringLiteral("Mountain Echo"), QStringLiteral("Luna Eclipse"), QStringLiteral("Lunar Phases"), 255000, kCoverRelease1, QUrl("http://localhost:8080/stream/triagrutrika-ak-47-tebe-ponravitsja.mp3")},
        {QStringLiteral("t5"), QStringLiteral("Neon Nights"), QStringLiteral("Pulse Riot"), QStringLiteral("Afterglow"), 192000, kCoverRelease3, QUrl("http://localhost:8080/stream/velial-squad-feat.-meep-amp-brutto-desjatiletie.mp3")},
        {QStringLiteral("t6"), QStringLiteral("Golden Hour"), QStringLiteral("Wildflower"), QStringLiteral("Bloom"), 230000, kCoverRelease4, QUrl("http://localhost:8080/stream/velial-squad-glubina.mp3")},
        {QStringLiteral("t7"), QStringLiteral("Electric Skyline"), QStringLiteral("Pulse Riot"), QStringLiteral("Afterglow"), 270000, kCoverRelease3, QUrl("http://localhost:8080/stream/velial-squad-my-bolny.mp3")},
        {QStringLiteral("t8"), QStringLiteral("Velvet Sky"), QStringLiteral("Wildflower"), QStringLiteral("Bloom"), 213000, kCoverRelease4, QUrl("http://localhost:8080/stream/velial-squad-warlocks.mp3")},
    };
}

} // namespace

namespace MockData {

QVector<Track> allTracks() {
    static const QVector<Track> tracks = buildTracks();
    return tracks;
}

Track trackById(const QString &id) {
    for (const auto &t : allTracks())
        if (t.id == id) return t;
    return {};
}

QVector<Playlist> playlists() {
    const auto tracks = allTracks();
    auto byId = [&tracks](const QString &id) {
        for (const auto &t : tracks) if (t.id == id) return t;
        return Track{};
    };

    static const QVector<Playlist> lists = {
        {QStringLiteral("pl-chill"), QStringLiteral("Chill Vibes"),
         QStringLiteral("Laid-back beats to help you relax"), kCoverChill, QStringLiteral("StreamBeats"),
         {byId("t1"), byId("t2"), byId("t3"), byId("t6")}},
        {QStringLiteral("pl-workout"), QStringLiteral("Workout Mix"),
         QStringLiteral("High-energy tracks to fuel your workout"), kCoverWorkout, QStringLiteral("StreamBeats"),
         {byId("t7"), byId("t5"), byId("t8"), byId("t4")}},
        {QStringLiteral("pl-focus"), QStringLiteral("Focus Flow"),
         QStringLiteral("Instrumental focus for deep work"), kCoverFocus, QStringLiteral("StreamBeats"),
         {byId("t4"), byId("t1"), byId("t3")}},
        {QStringLiteral("pl-nightdrive"), QStringLiteral("Night Drive"),
         QStringLiteral("Moody electronic for late night drives"), kCoverNightDrive, QStringLiteral("StreamBeats"),
         {byId("t5"), byId("t7"), byId("t2"), byId("t8")}},
    };
    return lists;
}

Playlist playlistById(const QString &id) {
    for (const auto &p : playlists())
        if (p.id == id) return p;
    return {};
}

QVector<Artist> artists() {
    const auto tracks = allTracks();
    auto byId = [&tracks](const QString &id) {
        for (const auto &t : tracks) if (t.id == id) return t;
        return Track{};
    };

    static const QVector<Artist> list = {
        {QStringLiteral("ar-luna"), QStringLiteral("Luna Eclipse"), 1300000, kArtistLuna,
         {byId("t1"), byId("t4")},
         {{QStringLiteral("al-lunar-phases"), QStringLiteral("Lunar Phases"), QStringLiteral("Luna Eclipse"), 2024, kCoverRelease1},
          {QStringLiteral("al-eclipse-sessions"), QStringLiteral("Eclipse Sessions"), QStringLiteral("Luna Eclipse"), 2021, kCoverChill}}},
        {QStringLiteral("ar-azure"), QStringLiteral("Azure Sky"), 850000, kArtistAzure,
         {byId("t2"), byId("t3")},
         {{QStringLiteral("al-horizon"), QStringLiteral("Horizon"), QStringLiteral("Azure Sky"), 2022, kCoverRelease2}}},
    };
    return list;
}

Artist artistById(const QString &id) {
    for (const auto &a : artists())
        if (a.id == id) return a;
    return {};
}

QVector<Album> newReleases() {
    static const QVector<Album> list = {
        {QStringLiteral("al-lunar-phases"), QStringLiteral("Lunar Phases"), QStringLiteral("Luna Eclipse"), 2024, kCoverRelease1},
        {QStringLiteral("al-horizon"), QStringLiteral("Horizon"), QStringLiteral("Azure Sky"), 2024, kCoverRelease2},
        {QStringLiteral("al-afterglow"), QStringLiteral("Afterglow"), QStringLiteral("Pulse Riot"), 2023, kCoverRelease3},
        {QStringLiteral("al-bloom"), QStringLiteral("Bloom"), QStringLiteral("Wildflower"), 2024, kCoverRelease4},
    };
    return list;
}

QVector<Genre> genres() {
    static const QVector<Genre> list = {
        {QStringLiteral("Pop"), QStringLiteral("#EC2891"), kCoverRelease1},
        {QStringLiteral("Rock"), QStringLiteral("#F0801E"), kCoverRelease3},
        {QStringLiteral("Hip-Hop"), QStringLiteral("#A855E0"), kCoverRelease4},
        {QStringLiteral("Electronic"), QStringLiteral("#2E7FF0"), kCoverRelease2},
        {QStringLiteral("Jazz"), QStringLiteral("#16C55A"), kCoverChill},
        {QStringLiteral("Classical"), QStringLiteral("#E8A400"), kCoverFocus},
    };
    return list;
}

} // namespace MockData
