//
//  LineChartView.swift
//  SwiftCharts-Samples
//
//  Created by Steven Liu on 9/28/25.
//

import SwiftUI
import Charts

struct LineChartView: View {
    @State private var showRuleMarks = false

    var body: some View {
        VStack {
            GroupBox("Bar Chart") {
                VStack(alignment: .leading) {
                    HStack {
                        Text("Monthly Starbucks Sales by Product")
                        Spacer()

                    }

                    Chart {
                        ForEach(BarChartModel.dataSeries, id: \.name) {
                            LineMark(
                                x: .value("Name", $0.name),
                                y: .value("Sales", $0.sales)
                            )
                            .interpolationMethod(.catmullRom)
                            .foregroundStyle(by: .value("Store", $0.store))
                            .symbol(Circle().strokeBorder(lineWidth: 2))

                        }

                        if showRuleMarks {

                            RuleMark(y: .value("Average Sales of Store A", BarChartModel.averageSalesOfStoreA))
                                .annotation(position: .topLeading) {
                                    Text("Average sales of store A")
                                        .font(.caption)
                                        .padding(5)
                                        .offset(x: 150)
                                }
                                .foregroundStyle(.red)

                            RuleMark(y: .value("Average Sales of Store B", BarChartModel.averageSalesOfStoreB))
                                .annotation(position: .topLeading) {
                                    Text("Average sales of store B")
                                        .font(.caption)
                                        .padding(5)
                                        .offset(x: 150)
                                }
                                .foregroundStyle(.red)

                        }
                    }
                    .chartPlotStyle(content: { plotArea in
                        plotArea
                            .frame(height: 300)
                            .background(.green.opacity(0.2))
                            .border(.green, width: 1)
                    })
                    .chartForegroundStyleScale([
                        "Store A": .blue,
                        "Store B": .green
                    ])
                }
            }

            Button(showRuleMarks ? "No Average" : "Show Average") {
                withAnimation(.spring) {
                    showRuleMarks.toggle()
                }


            }
        }
        .padding()
    }
}

struct LineChartModel {
    static let dataSeries = [
        // MARK: Store A's data (high + consistent → higher average, low variance)
        (store: "Store A", name: "Latte", sales: 950),
        (store: "Store A", name: "Macchiato", sales: 930),
        (store: "Store A", name: "Pumpkin Spice Latte", sales: 920),
        (store: "Store A", name: "Cold Brew", sales: 940),
        (store: "Store A", name: "Frappuccino", sales: 960),
        (store: "Store A", name: "Americano", sales: 945),

        // MARK: Store B's data (lower average, huge variance)
        (store: "Store B", name: "Latte", sales: 100),
        (store: "Store B", name: "Macchiato", sales: 450),
        (store: "Store B", name: "Pumpkin Spice Latte", sales: 1100),
        (store: "Store B", name: "Cold Brew", sales: 300),
        (store: "Store B", name: "Frappuccino", sales: 50),
        (store: "Store B", name: "Americano", sales: 700)
    ]

    static var maxSales: Double {
        let allSales = Self.dataSeries.map { $0.sales }
        return Double(allSales.max()!)
    }

    static var averageSalesOfStoreA: Double {
        let allSales = dataSeries.filter { $0.store == "Store A" }.map { $0.sales }
        let sum = allSales.reduce(0, +)
        return allSales.isEmpty ? 0 : Double(sum) / Double(allSales.count)
    }

    static var averageSalesOfStoreB: Double {
        let allSales = dataSeries.filter { $0.store == "Store B" }.map { $0.sales }
        let sum = allSales.reduce(0, +)
        return allSales.isEmpty ? 0 : Double(sum) / Double(allSales.count)
    }
}

#Preview {
    LineChartView()
}
