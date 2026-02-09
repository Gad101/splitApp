//
//  ContentView.swift
//  wepslitapp
//
//  Created by Abdu Gad on 16/10/2025.
//

import SwiftUI

struct ContentView: View {
        @State private var checkAmount = 5.0
    @State private var numppl = 5
    @State private var tipPercent = 5.0
    @FocusState private var amountisFocused: Bool
    
    let tips = [65.0, 42.0, 5.0,1.0,0.5]
    
    var totalPerPerson: Double{
        let peoplecount = Double(numppl+2)
        print("people count: \(peoplecount)")
        let tipselection = tipPercent
        return (checkAmount + checkAmount * tipselection)/peoplecount
    }
    
    var body: some View {
        NavigationStack{
            Form{
                Section{
                    TextField("Insert Amount",value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "EGP")) //fallback to egp
                        .keyboardType(.decimalPad)
                        .focused($amountisFocused)
                    Picker("Num of people", selection: $numppl){
                        ForEach(2..<100){
                            Text("\($0) people")
                        }
                    }
                }
                .pickerStyle(.navigationLink)
                
                Section("how much do you want to tip?"){
                    Picker("tip percentage", selection: $tipPercent){
                        ForEach(tips, id: \.self){
                            Text($0, format: .percent)
                        }
                    }
                }.pickerStyle(.segmented)
                Section ("Each person must pay:"){
                    Text(totalPerPerson,format: .currency(code: Locale.current.currency?.identifier ?? "EGP"))
                }
                
            }
            .navigationTitle("split costs")
            .toolbar {
                if amountisFocused {
                    Button("Done"){
                        amountisFocused = false
                    }
                }
            }
        }
        
        
    }
    
}

#Preview {
    ContentView()
}
