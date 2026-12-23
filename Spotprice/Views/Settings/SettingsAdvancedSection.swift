//
//  SettingsAdvancedSection.swift
//  Spotprice
//

import SwiftUI

struct SettingsAdvancedSection: View {
    @Bindable var settings: ConsumptionSettings

    var body: some View {
        Section {
            SettingsSummaryRow(title: "Skatt på el", value: energyTaxText)
            SettingsSummaryRow(title: "Elcertifikat", value: certificateText)

            Toggle(EffectTariffCopy.toggleTitle, isOn: $settings.includeHypotheticalEffectTariff)
        } header: {
            Text("Skatt och avgifter")
        } footer: {
            VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                Text(EffectTariffCopy.explanation)
                Text(taxInfoText)
            }
        }
    }

    private var energyTaxText: String {
        formattedOre(settings.costProfile.energyTaxOrePerKWh)
    }

    private var certificateText: String {
        let ore = settings.costProfile.certificateFeeOrePerKWh
        if ore == 0 {
            return "Ingår i påslaget"
        }
        return formattedOre(ore)
    }

    private var taxInfoText: String {
        if ElectricityCertificateFee.isBundledInRetailMarkup(
            providerId: settings.selectedProviderId,
            gridCompanyId: settings.costProfile.gridCompanyId
        ) {
            return "Vaggeryds Energi tar elcertifikat i påslaget, inte som egen rad. Skatten på el följer Skatteverkets belopp för året."
        }
        return "Skatten på el följer Skatteverkets belopp för året. Elcertifikat är en schablon om avtalet inte redan räknar in den."
    }

    private func formattedOre(_ ore: Double) -> String {
        "\(ore.formatted(.number.precision(.fractionLength(0...3)))) öre/kWh"
    }
}
