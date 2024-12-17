import apn from '@parse/node-apn'
import * as path from 'path';

export class PushNotificationService {
  private apnProvider: apn.Provider;

  constructor() {
    this.apnProvider = new apn.Provider({
      token: {
        key: path.resolve(__dirname, '../keys/AuthKey_9DW4M9LV23.p8'), // Path to your APNs key file
        keyId: "9DW4M9LV23",      // Key ID from Apple Developer Portal
        teamId: "W5LPF6M2HH",    // Team ID from Apple Developer Portal
      },
      production: false, // Set to true for production environment
    });
  }

  /**
   * Sends a push notification to a specific device.
   * @param deviceToken - APNs device token
   * @param title - Notification title
   * @param body - Notification body
   */
  async sendNotification(
    deviceToken: string,
    title: string,
    body: string,
  ): Promise<void> {
    const notification = new apn.Notification();

    notification.alert = {
      title: title,
      body: body,
    };
    notification.topic = "nl.fontys.prj324.group09"; // Replace with your app's Bundle ID
    notification.sound = "default";
    notification.payload = { customData: "Any custom payload" };

    try {
      const result = await this.apnProvider.send(notification, deviceToken);
      console.log("Push Notification Result:", result);
    } catch (error) {
      console.error("Error sending push notification:", error);
    }
  }
}
