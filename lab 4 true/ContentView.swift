
import SwiftUI

struct ContentView: View {
    

    var body: some View {

        ZStack {
            Color(red: 0.92, green: 0.95, blue: 1.0)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {

                    Text("Мій особистий профіль")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                        .padding(.top, 25)

                
                    ZStack {
                        Circle()
                            .fill(Color.blue.opacity(0.2))
                            .frame(width: 160, height: 160)

                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 140, height: 140)
                            .foregroundColor(.blue)
                    }
                    .shadow(color: .gray.opacity(0.3),
                            radius: 8, x: 0, y: 5)

                    VStack(spacing: 8) {
                        Text("Ім'я Прізвище")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.black)

                        Text("Студент")
                            .font(.headline)
                            .foregroundColor(.gray)

                        Text("Майбутній фахівець у сфері IT")
                            .font(.subheadline)
                            .foregroundColor(.blue)
                    }

                    Rectangle()
                        .fill(Color.blue.opacity(0.3))
                        .frame(height: 2)
                        .padding(.horizontal, 30)

                    VStack(alignment: .leading, spacing: 15) {

                        Text("Про мене")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.blue)

                        HStack {
                            Image(systemName: "calendar")
                                .foregroundColor(.blue)

                            Text("Вік: 18 років")
                                .font(.body)

                            Spacer()
                        }

                        HStack {
                            Image(systemName: "location.fill")
                                .foregroundColor(.blue)

                            Text("Місто: Львів")
                                .font(.body)

                            Spacer()
                        }

                        HStack {
                            Image(systemName: "graduationcap.fill")
                                .foregroundColor(.blue)

                            Text("Освіта: Студент")
                                .font(.body)

                            Spacer()
                        }

                        HStack {
                            Image(systemName: "laptopcomputer")
                                .foregroundColor(.blue)

                            Text("Спеціальність: Інженерія програмного забезпечення")
                                .font(.body)

                            Spacer()
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(15)
                    .shadow(color: .gray.opacity(0.2),
                            radius: 5, x: 0, y: 3)
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 12) {

                        Text("Мої захоплення")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.blue)

                        HStack(spacing: 5) {

                            hobbyItem(icon: "music.note", title: "Музика")

                            hobbyItem(icon: "book.fill", title: "Читання")

                            hobbyItem(icon: "gamecontroller.fill", title: "Ігри")

                            hobbyItem(icon: "sportscourt.fill", title: "Спорт")
                        }                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(15)
                    .shadow(color: .gray.opacity(0.2),
                            radius: 5, x: 0, y: 3)
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 10) {

                        Text("Напиши щось про себе:")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.blue)

                        TextField("Введіть текст...", text: .constant(""))
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.blue, lineWidth: 1)
                            )
                    }
                    .padding(.horizontal)

                    Text("Дякую за перегляд мого профілю!")
                        .font(.footnote)
                        .foregroundColor(.gray)
                        .padding(.bottom, 25)
                }
            }
        }
    }


    func hobbyItem(icon: String, title: String) -> some View {
        VStack(spacing: 8) {

            Image(systemName: icon)
                .font(.largeTitle)
                .foregroundColor(.blue)

            Text(title)
                .font(.caption)
                .foregroundColor(.black)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.blue.opacity(0.1))
        .cornerRadius(12)
    }


#Preview {
    ContentView()
}
