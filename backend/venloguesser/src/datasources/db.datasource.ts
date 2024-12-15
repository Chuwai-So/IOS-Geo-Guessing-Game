import {inject, lifeCycleObserver, LifeCycleObserver} from '@loopback/core';
import {juggler} from '@loopback/repository';

const config = {
  name: 'db',
  connector: 'postgresql',
   url: 'postgresql://prj3_group9_ios_2_user:DvaJV810RzrsGLh1fSSSAAbhsGQSehYS@dpg-ctbfjnd6l47c73bedqmg-a.frankfurt-postgres.render.com:5432/prj3_group9_ios_2?ssl=true',
  connectionTimeout: 3000
  // host:'db',
  // port:5432,
  // user:'postgres',
  // password:'mypassword',
  // database:'db',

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
