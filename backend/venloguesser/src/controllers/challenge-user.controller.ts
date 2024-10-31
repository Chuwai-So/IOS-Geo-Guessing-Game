import {
  repository,
} from '@loopback/repository';
import {
  param,
  get,
  getModelSchemaRef,
} from '@loopback/rest';
import {
  Challenge,
  User,
} from '../models';
import {ChallengeRepository} from '../repositories';

export class ChallengeUserController {
  constructor(
    @repository(ChallengeRepository)
    public challengeRepository: ChallengeRepository,
  ) { }

  @get('/challenges/{id}/user', {
    responses: {
      '200': {
        description: 'User belonging to Challenge',
        content: {
          'application/json': {
            schema: getModelSchemaRef(User),
          },
        },
      },
    },
  })
  async getUser(
    @param.path.number('id') id: typeof Challenge.prototype.id,
  ): Promise<User> {
    return this.challengeRepository.user(id);
  }
}
