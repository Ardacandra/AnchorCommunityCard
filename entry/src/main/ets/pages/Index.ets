interface ContactInfo {
  name: string;
  relationship: string;
  phone: string;
}

interface CommunityCardModel {
  fullName: string;
  homeAddress: string;
  preferredLanguage: string;
  emergencyContact: ContactInfo;
  secondaryContact: ContactInfo;
  bloodType: string;
  allergies: string[];
  medicalSummary: string;
  lastUpdatedAt: string;
}

@Entry
@Component
struct Index {
  private readonly PAGE_WIDTH: string = '80%';
  private readonly PAGE_HEIGHT: string = '82%';
  private readonly MEDICAL_PAGE_HEIGHT: string = '70%';

  private profile: CommunityCardModel = {
    fullName: 'Tan Mei Lin',
    homeAddress: 'Blk 221 Ang Mo Kio Ave 1, #09-102, Singapore 560221',
    preferredLanguage: 'English, Mandarin',
    emergencyContact: {
      name: 'Daniel Tan',
      relationship: 'Son',
      phone: '+65 xxxx xxxx'
    },
    secondaryContact: {
      name: 'Lim Siew Hoon',
      relationship: 'Neighbor',
      phone: '+65 xxxx xxxx'
    },
    bloodType: 'O+',
    allergies: ['Penicillin', 'Peanuts'],
    medicalSummary: 'Mild dementia. Hypertension medication at 8AM and 8PM.',
    lastUpdatedAt: '2026-03-13 09:30'
  };

  @Builder
  buildPageTitle(title: string) {
    Text(title)
      .fontSize(10)
      .fontColor('#83D1FF')
      .fontWeight(FontWeight.Medium)
      .textAlign(TextAlign.Center)
      .width('100%')
      .margin({ bottom: 2 })
  }

  @Builder
  buildContactRow(label: string, contact: ContactInfo, accent: string) {
    Column({ space: 2 }) {
      Text(label)
        .fontSize(11)
        .fontColor(accent)
        .fontWeight(FontWeight.Bold)

      Row() {
        Column({ space: 1 }) {
          Text(contact.name)
            .fontSize(15)
            .fontColor('#F4F8FF')
            .fontWeight(FontWeight.Medium)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
          Text(contact.relationship)
            .fontSize(11)
            .fontColor('#A8B8CA')
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
        }
        .layoutWeight(3)
        .alignItems(HorizontalAlign.Start)

        Text(contact.phone)
          .fontSize(13)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Bold)
          .layoutWeight(2)
          .textAlign(TextAlign.End)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .width('100%')
    }
    .width('100%')
    .padding({ left: 10, right: 10, top: 6, bottom: 6 })
    .backgroundColor('#14243A')
    .borderRadius(12)
  }

  @Builder
  buildHelpPage() {
    Column({ space: 6 }) {
      this.buildPageTitle('ANCHOR COMMUNITY CARD')

      Text(this.profile.fullName)
        .fontSize(28)
        .fontColor('#F8FBFF')
        .fontWeight(FontWeight.Bold)
        .textAlign(TextAlign.Center)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')

      Text('If disoriented, please call family.')
        .fontSize(13)
        .fontColor('#D4DCE8')
        .textAlign(TextAlign.Center)
        .lineHeight(18)
        .maxLines(2)
        .width('100%')

      Column({ space: 2 }) {
        Text('CALL PRIMARY CONTACT')
          .fontSize(11)
          .fontColor('#FFE79A')
          .fontWeight(FontWeight.Bold)

        Text(this.profile.emergencyContact.name)
          .fontSize(16)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Bold)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Text(this.profile.emergencyContact.relationship + '  |  ' + this.profile.emergencyContact.phone)
          .fontSize(13)
          .fontColor('#E5EDF9')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .width('100%')
      .padding({ left: 10, right: 10, top: 8, bottom: 8 })
      .backgroundColor('#1B304C')
      .borderRadius(14)

      Text('Swipe for contacts and medical info')
        .fontSize(10)
        .fontColor('#7F93AA')
        .textAlign(TextAlign.Center)
        .width('100%')
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .width(this.PAGE_WIDTH)
    .height(this.PAGE_HEIGHT)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  buildContactsPage() {
    Column({ space: 6 }) {
      this.buildPageTitle('EMERGENCY CONTACTS')
      this.buildContactRow('Primary', this.profile.emergencyContact, '#FFCF66')
      this.buildContactRow('Secondary', this.profile.secondaryContact, '#95F1C7')

      Text('Resident: ' + this.profile.fullName)
        .fontSize(10)
        .fontColor('#90A0B2')
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')
    }
    .width(this.PAGE_WIDTH)
    .height(this.PAGE_HEIGHT)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  buildInfoTile(label: string, value: string, accent: string = '#EAF2FF') {
    Column({ space: 2 }) {
      Text(label)
        .fontSize(9)
        .fontColor('#8EA3B9')
      Text(value)
        .fontSize(14)
        .fontColor(accent)
        .fontWeight(FontWeight.Bold)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .layoutWeight(1)
    .alignItems(HorizontalAlign.Start)
    .padding({ left: 7, right: 7, top: 6, bottom: 6 })
    .backgroundColor('#13253A')
    .borderRadius(10)
  }

  @Builder
  buildInfoBlock(title: string, value: string, maxLines: number = 2) {
    Column({ space: 3 }) {
      Text(title)
        .fontSize(9)
        .fontColor('#93A8BD')
        .fontWeight(FontWeight.Medium)
      Text(value)
        .fontSize(11)
        .fontColor('#E3EBF8')
        .lineHeight(15)
        .maxLines(maxLines)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
    }
    .width('100%')
    .padding({ left: 7, right: 7, top: 6, bottom: 6 })
    .backgroundColor('#0F1E32')
    .borderRadius(10)
  }

  @Builder
  buildAllergyChips() {
    Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Start }) {
      ForEach(this.profile.allergies, (item: string) => {
        Text(item)
          .fontSize(10)
          .fontColor('#0A1630')
          .fontWeight(FontWeight.Medium)
          .padding({ left: 7, right: 7, top: 2, bottom: 2 })
          .backgroundColor('#BFE4FF')
          .borderRadius(8)
          .margin({ right: 5, bottom: 5 })
      })
    }
    .width('100%')
  }

  @Builder
  buildMedicalPage() {
    Column({ space: 2 }) {
      this.buildPageTitle('MEDICAL AND INFO')

      Column({ space: 3 }) {
        Text() {
          Span('Blood Type: ')
            .fontColor('#77D7FF')
            .fontWeight(FontWeight.Bold)
          Span(this.profile.bloodType)
            .fontColor('#EAF3FF')
        }
        .fontSize(10)
        .lineHeight(13)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')

        Text() {
          Span('Language: ')
            .fontColor('#8FF0C4')
            .fontWeight(FontWeight.Bold)
          Span(this.profile.preferredLanguage)
            .fontColor('#EAF3FF')
        }
        .fontSize(10)
        .lineHeight(13)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')

        Text() {
          Span('Allergies: ')
            .fontColor('#FFD37A')
            .fontWeight(FontWeight.Bold)
          Span(this.profile.allergies.join(', '))
            .fontColor('#EAF3FF')
        }
        .fontSize(10)
        .lineHeight(13)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')

        Text() {
          Span('Address: ')
            .fontColor('#C6B0FF')
            .fontWeight(FontWeight.Bold)
          Span(this.profile.homeAddress)
            .fontColor('#EAF3FF')
        }
        .fontSize(10)
        .lineHeight(13)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')

        Text() {
          Span('Medical: ')
            .fontColor('#FF9FA0')
            .fontWeight(FontWeight.Bold)
          Span(this.profile.medicalSummary)
            .fontColor('#EAF3FF')
        }
        .fontSize(10)
        .lineHeight(13)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')

        Text() {
          Span('Updated: ')
            .fontColor('#7EA0BA')
            .fontWeight(FontWeight.Bold)
          Span(this.profile.lastUpdatedAt)
            .fontColor('#9FB4C8')
        }
        .fontSize(9)
        .lineHeight(12)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')
      }
      .width('100%')
      .padding({ left: 3, right: 3, top: 2, bottom: 24 })
    }
    .width('84%')
    .height(this.MEDICAL_PAGE_HEIGHT)
    .justifyContent(FlexAlign.Start)
    .alignItems(HorizontalAlign.Center)
    .padding({ top: 10, bottom: 4 })
  }

  build() {
    Stack() {
      Swiper() {
        this.buildHelpPage()
        this.buildContactsPage()
        this.buildMedicalPage()
      }
      .width('100%')
      .height('100%')
      .indicator(true)
      .loop(false)
      .autoPlay(false)
      .duration(260)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0A111B')
  }
}