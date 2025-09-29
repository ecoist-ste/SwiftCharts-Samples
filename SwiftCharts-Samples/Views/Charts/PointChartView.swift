//
//  PointChartView.swift
//  SwiftCharts-Samples
//
//  Created by Steven Liu on 9/28/25.
//

import SwiftUI
import Charts

// MARK: Chapter 4 - Use PointMark to render 3d scatterplot
// MARK: 4.1 Use PointMark(x:y:z)
// MARK: 4.2 Use Chart3DPose to allow for interactivity
// MARK: 4.3 Customize the chart's label, axis, etc.

struct PointChartView: View {
    @State var pose: Chart3DPose = .default

    var body: some View {
        Chart3D(penguins) { penguin in
            PointMark(
                x: .value("Flipper Length", penguin.flipperLength),
                y: .value("Weight", penguin.weight),
                z: .value("Beak Length", penguin.beakLength)
            )
            .foregroundStyle(by: .value("Species", penguin.species))
            .symbolSize(0.035)
        }
        .frame(height: 400)
        .chart3DPose($pose)
        .chartXAxisLabel("Flipper Length (mm)")
        .chartYAxisLabel("Weight (kg)")
        .chartZAxisLabel("Beak Length (mm)")
        .chartXAxis {
            AxisMarks {
                AxisValueLabel()
            }
        }
        .chartYAxis {
            AxisMarks {
                AxisValueLabel()
            }
        }
        .chartZAxis {
            AxisMarks {
                AxisValueLabel()

            }
        }
        .chartPlotStyle {
            $0.background(.pink.opacity(0.2))
                .border(Color.pink, width: 1)
        }

    }
}

let penguins: [Penguin] = [
    Penguin(species: "Adelie", flipperLength: 20, weight: 25, beakLength: 22),
    Penguin(species: "Adelie", flipperLength: 30, weight: 28, beakLength: 32),
    Penguin(species: "Adelie", flipperLength: 25, weight: 22, beakLength: 27),

    Penguin(species: "Chinstrap", flipperLength: 45, weight: 50, beakLength: 48),
    Penguin(species: "Chinstrap", flipperLength: 55, weight: 52, beakLength: 57),
    Penguin(species: "Chinstrap", flipperLength: 60, weight: 58, beakLength: 62),

    Penguin(species: "Gentoo", flipperLength: 70, weight: 72, beakLength: 74),
    Penguin(species: "Gentoo", flipperLength: 80, weight: 78, beakLength: 82),
    Penguin(species: "Gentoo", flipperLength: 90, weight: 88, beakLength: 92)
]


struct Penguin: Identifiable {
    let id = UUID()
    let species: String
    let flipperLength: Double   // mm
    let weight: Double          // kg
    let beakLength: Double      // mm
}



#Preview {
    PointChartView()
}
