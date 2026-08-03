//
//  EmployeeCard.swift
//  Login
//
//  Created by Elchanan Bloom on 8/3/26.
//

import SwiftUI

struct EmployeeCard: View {
    let employee: Employee
    var body: some View {
        VStack {
            Text(employee.name)
                .font(.title)
                .bold()
                .foregroundStyle(.primary)
            Divider()
            Text(employee.gender)
            Text(employee.designation)
            Text(employee.email)
            Text(employee.address)
            
        }
        .clipShape(.rect)
    }
}



#Preview {
    EmployeeCard(employee:
                    Employee(name: "Alex", gender: "Male", email: "alex@gmail.com", designation: "Senior iOS Developer", address: "Atlanta"))
}
