import SwiftUI
import PhotosUI
import UIKit

struct CaptureView: View {
    @State private var selectedImage: UIImage?
    @State private var pickerItem: PhotosPickerItem?
    @State private var showCamera = false
    @State private var showResult = false
    @StateObject private var vm = RecognitionViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                if let image = selectedImage {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 320)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                } else {
                    ContentUnavailableView(
                        "还没有选择图片",
                        systemImage: "photo",
                        description: Text("拍照或从相册选择一张食物照片")
                    )
                }

                HStack(spacing: 12) {
                    PhotosPicker(selection: $pickerItem, matching: .images) {
                        Label("相册", systemImage: "photo.on.rectangle")
                    }
                    .buttonStyle(.bordered)

                    Button {
                        showCamera = true
                    } label: {
                        Label("拍照", systemImage: "camera")
                    }
                    .buttonStyle(.bordered)
                    .disabled(!UIImagePickerController.isSourceTypeAvailable(.camera))
                }

                Button {
                    guard let image = selectedImage else { return }
                    Task {
                        await vm.recognize(image: image)
                        showResult = true
                    }
                } label: {
                    if vm.isRecognizing {
                        ProgressView()
                    } else {
                        Text("识别食物")
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(selectedImage == nil || vm.isRecognizing)

                if let message = vm.errorMessage {
                    Text(message)
                        .foregroundStyle(.red)
                        .font(.footnote)
                }
            }
            .padding()
            .navigationTitle("拍照识别")
            .onChange(of: pickerItem) { _, newItem in
                guard let newItem else { return }
                Task {
                    if let data = try? await newItem.loadTransferable(type: Data.self),
                       let image = UIImage(data: data) {
                        selectedImage = image
                    }
                }
            }
            .fullScreenCover(isPresented: $showCamera) {
                CameraPicker(image: $selectedImage, isPresented: $showCamera)
            }
            .sheet(isPresented: $showResult) {
                RecognitionResultView(image: selectedImage ?? UIImage(), vm: vm)
            }
        }
    }
}
