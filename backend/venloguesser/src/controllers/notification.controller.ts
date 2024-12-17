import {inject} from '@loopback/core';
import {post, requestBody} from '@loopback/rest';
import {PushNotificationService} from '../services/notification.service';

export class PushNotificationController {
  constructor(
    @inject('services.PushNotificationService')
    private pushNotificationService: PushNotificationService,
  ) {}

  @post('/send-notification')
  async sendNotification(
    @requestBody({
      content: {
        'application/json': {
          schema: {
            type: 'object',
            properties: {
              deviceToken: {type: 'string'},
              title: {type: 'string'},
              body: {type: 'string'},
            },
            required: ['deviceToken', 'title', 'body'],
          },
        },
      },
    })
      body: {deviceToken: string; title: string; body: string},
  ) {
    await this.pushNotificationService.sendNotification(
      body.deviceToken,
      body.title,
      body.body,
    );
    return {status: 'Notification sent'};
  }
}