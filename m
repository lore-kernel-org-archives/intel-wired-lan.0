Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED102606A329
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 07:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=xCfAIFp2;
	dkim=pass (2048-bit key, unprotected) header.d=aweta.nl header.i=@aweta.nl header.a=rsa-sha256 header.s=selector1 header.b=dXX3rEUV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A6F4660837;
	Tue,  1 Dec 2026 07:43:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D6Oyhlh_lCot; Tue,  1 Dec 2026 07:43:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 50A186081C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796111011;
	b=AoeFjmS2XCT6XFEFO4CDzioSFiW1C4kLrhVsWtkHM3aYvru0W3DHcKpjlKwZAGMfR4a8
	 j71tVTCOtJvsSyslR02Kvd+ioPx1uiLLViUJTwngpj8Cg869Ujp5MKjbzfzc2JaUz+ydO
	 zrABWv9unlXn0MfGqvssGhjF2eOj/tF5jFBVdkxAqRi1KgcANq1keU/GabijEXuO99HPf
	 /pem6/7OYrlu0lO5G7O4qvYMgCSnjSvBv1XQIh/UFVDywhN5DAHek8pN88ZXxA8DaknO6
	 yDPjMnXd0c3Es/1CZP/69bqb9TXRLc1W69S7a7o2w3mX8Wc+j5yTt6t7vgf6nWrOPCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796111011;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OTM+w/dtkuQ0k3As0bhzsxDb7DSeWetbJc3mBE8vHUY=;
	b=RBvYxbNo37phVWYFc7YgPUqAeoffRajKK2c9eqf4nCgEvhnTLYrlUBR9XA/pm4wX07aC
	 sMrJZw3kD/RhLtzelyG0KmG0tHd5hs8ZXOZhEXiY9Llugpit6k0FpOIGL2hmmFQNGjPVF
	 3APeOJANhrWiisRXdeLLXLEjRFyuHIRogCrGOtu3CeO7hjTiJODvdIvbAD2JPjh3Q2JA5
	 /QvrbUsp6/iSXE4MtkDGArMCj3wTy0vuo1GA0S/hOQbCBMPHbdy4BuzJOw2QL2dc5nG+H
	 BjvlqgL8i/4BrtfRUVc5W9nOM7ehzqgwwINKtQ1iRhv/YlIdflHfg4EACA9fbawTSEw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796111011;
	bh=OTM+w/dtkuQ0k3As0bhzsxDb7DSeWetbJc3mBE8vHUY=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xCfAIFp2jpKH0Dz8JCvUHMReLWLk0WqHbLLZEHSZDX7K+Yjd3VDGDKLjT3+S+jGWz
	 DEdnTE/klrXqD9DD4PHPPjTkOkluHKln+uDSj0IBTMqY145OUUIEGTVfHGW1MiA1Ip
	 HD0Od07SQr+C9/Noa5EdJWOIdjcoPbMCYdm9JJcWJ6eEwMPb/t8k9Gs3t8cqk1383a
	 1fVH4y6T9kc+T2BofWGhgUWoia5sL6Qo3OWmcYtUFn3stTbShKJfVq3RhtGjuq9zby
	 RNFYKOewYlnnjpByXvaF2CnYFSafvUgBl5Il/c5YM7hmIaOr1nw9S/9o6hsMH1cRel
	 Uql4Ff/gwYtZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 50A186081C;
	Tue,  1 Dec 2026 07:43:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 27EE6373
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:43:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 15E8740087
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:43:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c7VP4g6lyv3g for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 07:43:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0EDB640024
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=52.101.65.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.101.65.123;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=tkusters@aweta.nl; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=aweta.nl
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aweta.nl header.i=@aweta.nl header.a=rsa-sha256
 header.s=selector1 header.b=dXX3rEUV
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11021123.outbound.protection.outlook.com
 [52.101.65.123])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0EDB640024
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aweta.nl; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OTM+w/dtkuQ0k3As0bhzsxDb7DSeWetbJc3mBE8vHUY=;
 b=dXX3rEUV4D0jpVTslW+nlz2Cag1D6Q7cvaIgdS+i+PK70Hee5sGoTGb8emjoRc4VcvyoCa5DlV/6S5p5kTL2HMm4b6qcaiDlxCq0E3nfB3GaxhzOKCFh+jMFa7RX6Jf3nB7uSfnGmR3eKyq7wMaDx4Q3Ua7HNTafeFN2ASTNkMYSPMut0KZvw/osVOqigSBqKFlUcL7187et1ArTdoHgtrElhRdAdHbDlAPGqN4PVbQ4U3L83mRi70ROJM2UmtR/EReT5ff7S09IrQOtCC+QtAnFi4Eg0myq8lnYB9d0gHByJcIsEBZGEFkaEjQnA9AtYzSUHxiEuZAmhjJrxrRMuw==
Received: from AS5PR05MB11020.eurprd05.prod.outlook.com
 (2603:10a6:20b:67d::13) by VI0PR05MB355333.eurprd05.prod.outlook.com with
 HTTP via P2P; Tue, 1 Dec 2026 07:43:20 +0000
Received: from AS5PR05MB11020.eurprd05.prod.outlook.com
 ([fe80::2dc4:6bec:d87e:3492]) by AS5PR05MB11020.eurprd05.prod.outlook.com
 ([fe80::2dc4:6bec:d87e:3492%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:43:20 +0000
From: Tjerk Kusters <tkusters@aweta.nl>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
 "przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
 <davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
 "kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, 
 "ast@kernel.org" <ast@kernel.org>, "daniel@iogearbox.net"
 <daniel@iogearbox.net>, "hawk@kernel.org" <hawk@kernel.org>,
 "john.fastabend@gmail.com" <john.fastabend@gmail.com>, "sdf@fomichev.me"
 <sdf@fomichev.me>, "sven.auhagen@voleatech.de" <sven.auhagen@voleatech.de>,
 "richardcochran@gmail.com" <richardcochran@gmail.com>, "kurt@linutronix.de"
 <kurt@linutronix.de>, "sriram.yagnaraman@ericsson.com"
 <sriram.yagnaraman@ericsson.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 "maciej.fijalkowski@intel.com" <maciej.fijalkowski@intel.com>, "p@1g4.org"
 <p@1g4.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net v7 1/3] igb: do not let XDP frames span more than one
 Rx buffer
Thread-Topic: [PATCH net v7 1/3] igb: do not let XDP frames span more than one
 Rx buffer
Thread-Index: AQHdeN/UOX+0vKtuGUOrCvu4trjiVbc9HDqAgArBSkA=
Date: Tue, 1 Dec 2026 07:43:20 +0000
Message-ID: <AS5PR05MB11020BAB1282E8216E44ECDF9B94D2@AS5PR05MB11020.eurprd05.prod.outlook.com>
References: <20261120-igb-rx-ts-fix-v7-1-63b03045978e@aweta.nl>
 <179551973551.3135.7270095499525377709@kernel.org>
In-Reply-To: <179551973551.3135.7270095499525377709@kernel.org>
Accept-Language: en-US, nl-NL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aweta.nl;
x-ms-traffictypediagnostic: AS5PR05MB11020:EE_|VI0PR05MB355333:EE_
x-ms-publictraffictype: Email
client-request-id: 163ac1a1-45fc-4a13-a081-d658d883f8b6
request-id: 19a20bab-07ae-43fa-ba92-08df4f7ec547
x-ms-office365-filtering-correlation-id: 19a20bab-07ae-43fa-ba92-08df4f7ec547
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|7416014|38070700021|10067099003|56012099006|261022105027099003|261009223027099003|261021123027099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info: 61w06D8brIjEIpcj6WjBVkGhiQYEIpRerAEEWwSY7EBLLGWmt8MkAogvzjkkXypL0kqI/NR4C6qwPH17q2EPW8lJ6x9eCOi6+nij9wMtpQHNVzX1G9kMvLcKCkZ6kXoE4h/kSUY7a2ku9rPzxV2nfRsWuDqayscFId3BrU8RrGxr8DmGVorpDzA9AREffpnYlEPdH1c1WGK8mWrWgRaauOmZvGrwcPO7moqDNFrn0XzWTkU0IAKDcYlZw2WVE7sIxYKpI77l/M5gcGk8YrbB++11T+1hkz62SQqRK62uPjYDWp/80RB0KqJgdD4YKUNgmvMnxMp/G6DoAxS1Phey93P6CwOcB7JDtGjGiQVF+K9FD+4poPecPFsXhQ5l2aj1pNQ7jrEzUJJ4VHPmFNtYg5dPJERqK1Inoyu+UQcJL8aGdO/HF26iy8hKJKFIdu/NxJk5NAi9td9m3ea5efYT8nasM5YBaqLVBCFfmqE7qlhYrNREuOMl0yYoQGt0I8xCCe4kgHr2wIqFCPa0tK6EmiTofngPClvOd3gDfNW+YwnOlWyxny8sQXXLJzv1ZE3h1uJArgb3dAnkW9ZZm5JOLUerMJhLoTqNT5tOxdN1PFNQzrdl5xqoqAYZHoR7X4bXJvTqPgGyGxh92ODgjSF61liYel0kRRks6GvkO51ZpCpbJ9DpEazRKAUmNaXpwhpW
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(7416014)(38070700021)(10067099003)(56012099006)(261022105027099003)(261009223027099003)(261021123027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dWtMd3lhNThrSnVzbWRQeE8wdEVhenBvc0cvejBHam9MSnUyRlozTTltMWo1?=
 =?utf-8?B?NkQrNjd1bzl4Q2t2a2llM2ZCVjdxc3VzczFQeThrQkJPckhVSytJVVhCYVFp?=
 =?utf-8?B?dFVtZS9BTURoSmduWUVLZjZjTFpUeDYzRVAwTGc4eDA4U0R2aXdWQjNraEVW?=
 =?utf-8?B?UnpmMmFPZWFVUExhc1YzUmRFaWRERXU2bjZLQ2VOK0Nic01tNlB0VHMzR29i?=
 =?utf-8?B?NXVET1QxNnhXeXE5Q05qLzM0QmpKQjFKRjVmUXdUWUFpWWxWY3VTWDdQc1pR?=
 =?utf-8?B?cEVqeFZkOFZaREdQbTR5VWZOcFh6RFF5Q080ZURvU2llTi9sR1RkTWRoRXph?=
 =?utf-8?B?Q2QrSndOc3Y5UHZKMWJIcXlwaTI5R1JLTTVxdHAvNGtvREVpT0lrV2E5T3lI?=
 =?utf-8?B?TUI5cENCd256ekl6ellVSkZtTThwdE13enBLN2VwUUJOQVRjc1p0cTROWklY?=
 =?utf-8?B?K3NCS3ZqcTQzc3hkR1doTDZiUTJNMmpJMFp3dzBWUU1mWFQ5ZG1rOTJLc1VH?=
 =?utf-8?B?ODFTd05RQzNTamNjVFhBaUplaWR0SGZKRElsMzd5WCtlcFNEdkp0Yk9oa0RI?=
 =?utf-8?B?OGVKTFphYjNMYm8xbTQrVTE2UUdobzFzZzErQXVQQmI5MXgyTzRSMVJRQytM?=
 =?utf-8?B?ZHFsVlZsRjc1MGdsYWNQK3lZNXZtSW05NnE4YlJ5ZUVsVHY0ckx5V3JHekRJ?=
 =?utf-8?B?THEwN2VSOTJqbzZoU3JGOG9FTWRLMmFSZTBic1lkNzY0YkJJUXlVZUJBNzdn?=
 =?utf-8?B?VTNMdkNvNU9KM3ZMK09Lc2phTzV3N0J1QmU3K09Gc1NXUWpsMzVJMHVHSEM5?=
 =?utf-8?B?WFFKUzlRMm9mVkZOTkNVS3hINS9iODBYL2V5V2toZmlYdGhqQWYwZ1pNejV2?=
 =?utf-8?B?MEJkektadi9iWXF3eURoa1kxUFpYeEQ5NU1iVVVxendvNkM5TUZRQk5ZTmRB?=
 =?utf-8?B?N3ZMR0hhYXp0NW9oL1I1amxSeE9vejFqdDZ1S2NZRUh4YmNIcFlUWTA3bHp6?=
 =?utf-8?B?NjFDYnhnUTl5VEdrdTgwMDB5dXlLZmROWVJmUXpTMmlaL2wxS2dVQmpQOU1I?=
 =?utf-8?B?djNaYWZ2Wk9Iam8yLzBjaWZBc2JsKzdWcmtWYTJSOUR1V0dBWmFZMjlQUUdW?=
 =?utf-8?B?QWY2NnBMODBnZFJhdHVGYVQ2SHQ2UGZ2RnR4ejRlWWY3NURMUFBSR29aWHVW?=
 =?utf-8?B?UDRxNjF5djFKd29teWhGNWVxYU8zemh1R3hGWUtlNjRCL2MwOTNCYkt4c3NU?=
 =?utf-8?B?VW1tQW9TWk16aDJtZjlqckVUQjU0aG9wTjVEZmdxUmI0TVVqMjVMbzludW5I?=
 =?utf-8?B?UEg1RTZtRC9mSjh1YWI3aXFuUzBrNVNKQ2dlYWpMT1dhOExlTzlJM2lMRXhZ?=
 =?utf-8?B?V2M2VXpodjhYWUR2YUNlcXVnSnZZR293R3hGU1F1MEVTZUN0RlhTa2NIanNp?=
 =?utf-8?B?aHF4aHNmTmNhUHJqMDkwVDBNMU04d01VWTFJTmV5OG14OFJxdXFuc3paTUxu?=
 =?utf-8?B?SWR0czBUWm9SdVM0aWcyL3dxSjBZcmR1dzBqYnhKNUM3U0R3NlNrTkhjVTlp?=
 =?utf-8?B?RnFLKzgwV3FqSWhPRUV5VENJMkpxSTZBWURHUEozNW9mR2hyS2orQXRPUjFF?=
 =?utf-8?B?VVZEWU90UGpJVjRqaC9IUzl4UCtaT3VabVBIM3VTNnJSYTlUY0tjc0RHVkVm?=
 =?utf-8?B?REpLWUNzYVVBQ1pVaEVjYnd1NTFiRmtFQkkvelhNWEJHdFoxSElSSkV5aDhh?=
 =?utf-8?B?TmdJb2hwNHFkM2ZPRWpEVmFvbjZML2JxREpRNUk2R1NNSmlNWWwxU3duL2lU?=
 =?utf-8?B?R2xMaUM0QUZ1c2hkUm9MZEpDdFJVRFhPekk4azRFMy9hc0gzSGNLRW9rTXRu?=
 =?utf-8?B?dExXU1VOQUx5U2NCZmZQdEFMdWFHNWJsVGlxYnNQSU5DNStTd0cxaU9ZU2ph?=
 =?utf-8?B?NjJtZXEyL2d5YVFoK3B0eG5mNVFuRGhIRUNJU2xHdkZGSTVkak9hNWNnZXdB?=
 =?utf-8?B?Y2xLZEcwVmVDSGxxQlNCZDRhYWJhRGs1T25NVVlqdnQzWmdLZjkyam51eEI0?=
 =?utf-8?B?SGNydzJhNnFnalg0V3BLWmtBZ0RuS2F5TUt5YVk1di90V1RmOWU4UlJFbDVj?=
 =?utf-8?B?SGlkNVVtNXhGUmttK3ZuNk5maW5KME5uN2NXNzlyOHFrdXA0YnF6SURTOGJv?=
 =?utf-8?B?YXdabGx5UjQwb3FFS0cxYzF5OWZqd3BRYXVuSW1weHgrQXFWR1hpU2xLeVA0?=
 =?utf-8?B?Y0d2bkc2eDhMMnFPcDJHdm0xcC9laHUxSjUrNjlxaVRHNXBQYUVZZzlHNG9N?=
 =?utf-8?Q?iZ61beLSXKiYvlZU3f?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aweta.nl
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS5PR05MB11020.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19a20bab-07ae-43fa-ba92-08df4f7ec547
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 07:43:20.4063 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 6546512a-ba20-41bf-9d8d-c076dcbf6fd9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WweP21vDTPRiptirMfpiVLheMVHIRynWfGrizlJxwNvxLx1HqGixOvivFFCHeg7Xcj7iLdHawRZwJHOanvKn0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR05MB355333
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KFJlc2VudCBpbiByZXBseSB0byB0aGUgdjcgcmV2aWV3OyBJIGFuc3dlcmVkIHRoZSB2NiBtYWls
IGJ5IG1pc3Rha2UuKQ0KDQo+IC0gW0hpZ2hdIGlnYjogbWlzc2luZyBJR0JfVFNfSERSX0xFTiBy
b29tIGluIDIgS2lCIGJ1aWxkX3NrYiBidWZmZXJzIHdpdGgNCj4gICBYRFANCg0KVGhhdCBpcyB0
aGUgZmlyc3Qgb2xkZXIgaXNzdWUgaW4gdGhlIGNvdmVyIGxldHRlciwgYW5kIHRoaXMgcGF0Y2gg
ZG9lcw0Kbm90IGludHJvZHVjZSBpdCBvciBtYWtlIGl0IGVhc2llciB0byBoaXQuIGlnYl9za2Jf
cGFkKCkgaGFzIGxlZnQNCmV4YWN0bHkgSUdCX01BWF9GUkFNRV9CVUlMRF9TS0IgYnl0ZXMgYmVm
b3JlIHNrYl9zaGFyZWRfaW5mbyBzaW5jZQ0KOWNiYzk0OGI1YTIwICgiaWdiOiBhZGQgWERQIHN1
cHBvcnQiKSwgYW5kIHRoZSByZWNlaXZlIGxlbmd0aCBsaW1pdA0KKFJMUE1MLCBvciB0aGUgUEYg
cG9vbCBsaW1pdCB3aXRoIFZGcykgb24gdGhlc2UgcmluZ3Mgd2FzDQpJR0JfTUFYX0ZSQU1FX0JV
SUxEX1NLQiBiZWZvcmUgdGhpcyBwYXRjaCwgd2l0aCBhbmQgd2l0aG91dCBYRFAuIFdpdGgNClhE
UCBhdHRhY2hlZCwgdGhpcyBwYXRjaCBsb3dlcnMgdGhlIGxpbWl0IHRvIHRoZSBtYXhpbXVtIGZy
YW1lIHNpemUsIHNvDQp0aGUgb3ZlcmxhcCBjYW4gb25seSBnZXQgc21hbGxlci4gV2l0aG91dCBY
RFAgdGhlIGxpbWl0IGRvZXMgbm90IGNoYW5nZS4NCg0KVGhlIGNvbW1pdCBtZXNzYWdlIHNheXMg
dGhhdCB0aGUgYnVpbGRfc2tiIGZyYW1lIGxpbWl0IGlzIGtlcHQ7IHRoZQ0KaGVhZGVyIHJvb20g
aXMgb25seSBhZGRlZCB3aGVyZSB0aGUgbGltaXQgaXMgdGhlIGhhcmR3YXJlIGJ1ZmZlciBzaXpl
Lg0KVGhlIGNvbW1lbnQgYWJvdmUgaWdiX3hkcF9mcmFtZV9maXRzKCkgbWVhbnMgdGhhdCB0aGUg
ZnJhbWUgYW5kIHRoZQ0KaGVhZGVyIGRvIG5vdCBuZWVkIGEgc2Vjb25kIGhhcmR3YXJlIGJ1ZmZl
ciwgbm90IHRoYXQgdGhleSBmaXQgYmVmb3JlDQpza2Jfc2hhcmVkX2luZm8uIEkgY2FuIG1ha2Ug
dGhlIGNvbW1lbnQgc2F5IHRoYXQgaWYgdGhlcmUgaXMgYSB2OC4NCg0KUmVxdWlyaW5nIHRoZSBo
ZWFkZXIgcm9vbSBpbiB0aGUgYnVpbGRfc2tiIGJyYW5jaCB3b3VsZCByZWZ1c2UgWERQIGF0DQp0
aGUgZGVmYXVsdCBNVFUgMTUwMCwgYXMgdjQgZGlkLiBUaGUgcmVhbCBmaXggcmVzZXJ2ZXMgdGhl
IGhlYWRlciBpbg0KaWdiX3NrYl9wYWQoKSBmb3IgYWxsIGlnYiB1c2VycywgYWxzbyB3aXRob3V0
IFhEUCwgc28gSSBwb3N0ZWQgaXQNCnNlcGFyYXRlbHk7IGl0IGFwcGxpZXMgd2l0aCBvciB3aXRo
b3V0IHRoaXMgc2VyaWVzOg0KaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMTI3LWln
Yi1za2ItcGFkLXYxLTEtN2UwNjllYWYxNmQ3QGF3ZXRhLm5sLw0KDQo+IC0gW01lZGl1bV0gaWdi
X3hkcF9zZXR1cCgpIG5vdyBjYWxscw0KPiAgIHBtX3J1bnRpbWVfZ2V0X3N5bmMoJmFkYXB0ZXIt
PnBkZXYtPmRldikgd2hpbGUgaG9sZGluZyBSVE5MIChuZG9fYnBm4oCmDQoNClRoZSByYWNlIGlz
IHJlYWwsIGJ1dCBub3Qgc3BlY2lmaWMgdG8gdGhpcyBjYWxsLiBpZ2JfeGRwX3NldHVwKCkgYWxy
ZWFkeQ0Kd2FpdHMgaW4gdGhlIHNhbWUgd2F5IHdoZW4gdGhlIGludGVyZmFjZSBpcyB1cDogaWdi
X2Nsb3NlKCkgYW5kDQppZ2Jfb3BlbigpIGJvdGggY2FsbCBwbV9ydW50aW1lX2dldF9zeW5jKCkg
dW5kZXIgUlROTC4gX19pZ2Jfb3BlbigpIGRvZXMNCnNvIGZvciAiaXAgbGluayBzZXQgZGV2IGV0
aFggdXAiIG9uIGEgZG93biBwb3J0LCBhbmQgdGhlIGNvcmUgcmVzdW1lcw0KdGhlIGRldmljZSB1
bmRlciBSVE5MIGZvciBldGh0b29sIHJlcXVlc3RzLiBBbGwgb2YgdGhlc2UgY2FuIHJhY2Ugd2l0
aA0KdGhlIHN0YXJ0IG9mIHRoZSBzYW1lIGRlbGF5ZWQgcnVudGltZSBzdXNwZW5kLiBUaGUgcm9v
dCBjYXVzZSBpcyB0aGF0DQppZ2JfcnVudGltZV9zdXNwZW5kKCkgdGFrZXMgUlROTCBpbiBfX2ln
Yl9zaHV0ZG93bigpLiBUaGF0IG5lZWRzIGl0cyBvd24NCmZpeCwgd2hpY2ggY292ZXJzIHRoaXMg
Y2FsbCB0b28uDQoNCkRyb3BwaW5nIHRoZSByZXN1bWUgYWxvbmUgaXMgbm90IGFuIG9wdGlvbjog
bmV0ZGV2X3VwZGF0ZV9mZWF0dXJlcygpDQplbmRzIGluIGlnYl9yZXNldCgpIG9uIGEgZG93biBp
bnRlcmZhY2UsIHdoaWNoIHdyaXRlcyB0aGUgcmVnaXN0ZXJzIG9mDQphIHN1c3BlbmRlZCBkZXZp
Y2UuIFNraXBwaW5nIHRoZSB1cGRhdGUgb24gYSBzdXNwZW5kZWQgZGV2aWNlIHdvdWxkDQpsZWF2
ZSByeC1hbGwgb2ZmIGFsdGhvdWdoIGl0IHdhcyByZXF1ZXN0ZWQuDQoNCj4gLSBbSGlnaF0gVGhp
cyBwcm9ibGVtIHdhc24ndCBpbnRyb2R1Y2VkIGJ5IHRoaXMgcGF0Y2gsIGJ1dCBpdCB0b3VjaGVz
IHRoZQ0KPiAgIHNhbWUgVk1PTFIuUkxQTUwgZmllbGQgdGhlIHBhdGNoIG5vdyBtYW5hZ2VzLCBh
bmQgaXQgY3Jvc3NlcyBhIGd1ZXN0LeKApg0KDQpGaXhlZCBzZXBhcmF0ZWx5LCB0aGUgcGF0Y2gg
aXMgaW4gSW50ZWwncyBuZXQtcXVldWUgKGRldi1xdWV1ZSk6DQpodHRwczovL2xvcmUua2VybmVs
Lm9yZy9hbGwvMjAyNjExMDQtaWdiLXZmLXJscG1sLXYxLTEtNzI5NjIxYjYwZWVlQGF3ZXRhLm5s
Lw0K
