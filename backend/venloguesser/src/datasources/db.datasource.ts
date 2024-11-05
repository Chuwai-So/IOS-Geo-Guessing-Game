import {inject, lifeCycleObserver, LifeCycleObserver} from '@loopback/core';
import {juggler} from '@loopback/repository';

const config = {
  name: 'db',
  connector: 'postgresql',
  url: 'postgresql://prj3_group9_ios_user:4KeiRoZ3PCVljfewViCteDgv0pUGGcc8@dpg-cskuc2m8ii6s7381hp20-a.frankfurt-postgres.render.com:5432/prj3_group9_ios?ssl=true',
  host: '5432',
  port: 0,
  user: 'prj3_group9_ios_user',
  password: '4KeiRoZ3PCVljfewViCteDgv0pUGGcc8',
  database: 'prj3_group9_ios'
};

// Observe application's life cycle to disconnect the datasource when
// application is stopped. This allows the application to be shut down
// gracefully. The `stop()` method is inherited from `juggler.DataSource`.
// Learn more at https://loopback.io/doc/en/lb4/Life-cycle.html
@lifeCycleObserver('datasource')
export class DbDataSource extends juggler.DataSource
  implements LifeCycleObserver {
  static dataSourceName = 'db';
  static readonly defaultConfig = config;

  constructor(
    @inject('datasources.config.db', {optional: true})
    dsConfig: object = config,
  ) {
    super(dsConfig);
  }
}
