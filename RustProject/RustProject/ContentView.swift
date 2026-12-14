//
//  ContentView.swift
//  RustProject
//
//  Created by Quyet Transy on 13/12/26.
//

import SwiftUI

struct ContentView: View {
    @State private var firstNumber = "20"
    @State private var secondNumber = "22"
    @State private var addResult = "Chưa chạy"
    @State private var message = "Hello, Anvil!"
    @State private var lengthResult = "Chưa chạy"
    @State private var helloResult = "Chưa chạy"

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    GroupBox("hello_devworld()") {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Hàm không có giá trị trả về.")
                                .font(.subheadline)

                            Button("Gọi hello_devworld") {
                                hello_devworld()
                                helloResult = "Đã gọi hàm. Kiểm tra Xcode console nếu hàm có in log."
                            }
                            .buttonStyle(.borderedProminent)

                            Text(helloResult)
                                .font(.footnote)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    GroupBox("add_numbers(x, y)") {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                TextField("x", text: $firstNumber)
                                    .keyboardType(.numbersAndPunctuation)
                                    .textFieldStyle(.roundedBorder)
                                    .accessibilityLabel("Số thứ nhất")

                                TextField("y", text: $secondNumber)
                                    .keyboardType(.numbersAndPunctuation)
                                    .textFieldStyle(.roundedBorder)
                                    .accessibilityLabel("Số thứ hai")
                            }

                            Button("Tính tổng") {
                                testAddNumbers()
                            }
                            .buttonStyle(.borderedProminent)

                            Text(addResult)
                                .font(.footnote.monospaced())
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    GroupBox("string_length(sz_msg)") {
                        VStack(alignment: .leading, spacing: 12) {
                            TextField("Nhập chuỗi", text: $message)
                                .textFieldStyle(.roundedBorder)
                                .accessibilityLabel("Chuỗi cần đo độ dài")

                            Button("Đo độ dài") {
                                testStringLength()
                            }
                            .buttonStyle(.borderedProminent)

                            Text(lengthResult)
                                .font(.footnote.monospaced())
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding()
            }
            .navigationTitle("Anvil C API")
        }
    }

    private func testAddNumbers() {
        guard let x = Int32(firstNumber), let y = Int32(secondNumber) else {
            addResult = "Lỗi: nhập hai số nguyên trong phạm vi Int32."
            return
        }

        addResult = "\(x) + \(y) = \(add_numbers(x, y))"
    }

    private func testStringLength() {
        lengthResult = message.withCString { cString in
            "string_length = \(string_length(cString))"
        }
    }
}

#Preview {
    ContentView()
}
