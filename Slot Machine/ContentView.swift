//
//  ContentView.swift
//  Slot Machine
//
//  Created by Yogesh Yadav on 24/04/26.
//

import SwiftUI

enum Choice : Int, Identifiable{
    var id : Int{
        rawValue
    }
    case success, failure
}

struct ContentView: View {
    
    @State public var symbols = ["eating", "happy", "love"]
    @State public var numbers = [0, 1, 2]
    @State public var counter = 5
    @State public var showingAlert : Choice?
    
    var body: some View {
        ZStack{
            Image("sunshine")
                .resizable()
                .ignoresSafeArea(.all)
            
            VStack(spacing: 60){
                
                HStack(alignment: .center){
                    Image("fire")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .shadow(color: .gray, radius: 5, y: 5)
                    
                    Text("Slot Machine")
                        .font(.system(size: 35))
                        .foregroundColor(.black)
                        .fontWeight(.black)
                        .shadow(color: .gray, radius: 5, y: 5)
                    
                    Image("fire")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .shadow(color: .gray, radius: 5, y: 5)
                }
                .frame(width: .infinity, height: 50, alignment: .center)
                
                Text("Attempts Left - \(counter)")
                    .font(.title)
                    .foregroundColor(.black)
                    .fontWeight(.black)
                    .shadow(color: .gray, radius: 5, x: 5, y: 5)
                
                VStack(spacing: 30){
                    HStack(spacing: 50){
                        HectagonShape()
                            .fill(.white.opacity(0.6))
                            .frame(width: 100, height: 120, alignment: .center)
                            .overlay(
                                Image(symbols[numbers[0]])
                                    .resizable()
                                    .frame(width: 80, height: 70, alignment: .center)
                                    .shadow(color: .gray, radius: 5, x: 5, y: 5)
                            )
                        
                        HectagonShape()
                            .fill(.white.opacity(0.6))
                            .frame(width: 100, height: 120, alignment: .center)
                            .overlay(
                                Image(symbols[numbers[1]])
                                    .resizable()
                                    .frame(width: 80, height: 70, alignment: .center)
                                    .shadow(color: .gray, radius: 5, x: 5, y: 5)
                            )
                        
                    }
                    
                    HectagonShape()
                        .fill(.white.opacity(0.6))
                        .frame(width: 100, height: 120, alignment: .center)
                        .overlay(
                            Image(symbols[numbers[2]])
                                .resizable()
                                .frame(width: 80, height: 70, alignment: .center)
                                .shadow(color: .gray, radius: 5, x: 5, y: 5)
                        )
                    
                    HStack (spacing: 50){
                        HectagonShape()
                            .fill(.white.opacity(0.6))
                            .frame(width: 100, height: 120, alignment: .center)
                            .overlay(
                                Image(symbols[numbers[0]])
                                    .resizable()
                                    .frame(width: 80, height: 70, alignment: .center)
                                    .shadow(color: .gray, radius: 5, x: 5, y: 5)
                            )
                        
                        HectagonShape()
                            .fill(.white.opacity(0.6))
                            .frame(width: 100, height: 120, alignment: .center)
                            .overlay(
                                Image(symbols[numbers[1]])
                                    .resizable()
                                    .frame(width: 80, height: 70, alignment: .center)
                                    .shadow(color: .gray, radius: 5, x: 5, y: 5)
                            )
                        
                    }
                }
                
                Button(action: {
                    numbers[0] = Int.random(in: 0...2)
                    numbers[1] = Int.random(in: 0...2)
                    numbers[2] = Int.random(in: 0...2)
                    
                    counter -= 1
                    
                    if(numbers[0] == numbers[1] && numbers[1] == numbers[2]){
                        showingAlert = .success
                        counter = 5
                    }
                    
                    if(counter == 0){
                        showingAlert = .failure
                        counter = 5
                    }
                }){
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color("color"))
                        .frame(width: 200, height: 50, alignment: .center)
                        .shadow(color: .black, radius: 5, y: 5)
                        .overlay(Text("Spin")
                            .fontWeight(.black)
                            .font(.title2)
                            .foregroundColor(.black)
                        )
                    
                }
            }
            .alert(item: $showingAlert){alert -> Alert in
                switch alert{
                case .success:
                    return Alert(title: Text("Yaaaay! You Won"), message: Text("Congrutalations for the win."), dismissButton: .cancel())
                    
                case .failure:
                    return Alert(title: Text("Sorry for the loss :)"), message: Text("Better luck next time"), dismissButton: .cancel())
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
