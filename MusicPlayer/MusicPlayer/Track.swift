import Foundation

struct Track {
    let title: String
    let artist: String
    let fileName: String       // имя аудиофайла без расширения
    let fileExtension: String  // "mp3" или "m4a"
    let coverImageName: String // имя image set в Assets.xcassets
}

enum TrackLibrary {
    static let tracks: [Track] = [
        Track(
            title: "Москва Любит",
            artist: "Скриптонит",
            fileName: "Скриптонит - Москва Любит",
            fileExtension: "mp3",
            coverImageName: "cover1"
        ),
        Track(
            title: "Это Любовь",
            artist: "Скриптонит",
            fileName: "Скриптонит - Это Любовь",
            fileExtension: "mp3",
            coverImageName: "cover2"
        ),
        Track(
            title: "Космос",
            artist: "Скриптонит feat. Charusha",
            fileName: "Скриптонит feat. Charusha - Космос",
            fileExtension: "mp3",
            coverImageName: "cover3"
        ),
        Track(
            title: "Тону",
            artist: "HOLLYFLAME",
            fileName: "HOLLYFLAME - Тону",
            fileExtension: "mp3",
            coverImageName: "cover4"
        ),
        Track(
            title: "Половина",
            artist: "Ka-Re",
            fileName: "Ka-Re - Половина",
            fileExtension: "mp3",
            coverImageName: "cover5"
        ),
        Track(
            title: "По Твоим Следам",
            artist: "Ka-Re & Saro",
            fileName: "Ka-Re & Saro - По Твоим Следам",
            fileExtension: "mp3",
            coverImageName: "cover6"
        ),
        Track(
            title: "La Primavera",
            artist: "Manu Chao",
            fileName: "Manu_Chao_-_La_Primavera_(Pesni.CC)",
            fileExtension: "mp3",
            coverImageName: "cover7"
        ),
        Track(
            title: "I Got Love",
            artist: "Miyagi & Эндшпиль feat. Рем Дигга",
            fileName: "Miyagi & Эндшпиль feat. Рем Дигга - I Got Love",
            fileExtension: "mp3",
            coverImageName: "cover8"
        ),
        Track(
            title: "JYN URADY",
            artist: "NAZZARBECK",
            fileName: "NAZZARBECK_JYN_URADY",
            fileExtension: "mp3",
            coverImageName: "cover9"
        ),
        Track(
            title: "Вечер пятницы",
            artist: "Vakhid",
            fileName: "Vakhid - Вечер пятницы (hitmo.net)",
            fileExtension: "mp3",
            coverImageName: "cover10"
        )
    ]
}
