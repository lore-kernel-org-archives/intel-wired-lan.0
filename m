Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765B1606A32E
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 12:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Gn7RsOt8;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aoqmzSsg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 49E49820C0;
	Wed, 16 Dec 2026 12:28:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pR5xpHBcZFai; Wed, 16 Dec 2026 12:28:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AB399820C2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424108;
	b=CIkqBs+/xP7+f3VC/JiqUKbE/G023q89cGoDaeks1fUe/leZInO6v4Z/0djkelUtia4Y
	 2bDwgu5LWN1ojUSvsHbYiUbngQBSDpAc4xXAUtautdA0Ywd/iCUsZLPTVco6PSw8KZ0w/
	 9T1V+rKXMIP5GFFlQzhbwSIJ2ZVw8DFprAKDOI0oxNVTIy+j+BUWxsXv7XByOHWH5TlpK
	 +HhzxaYznfVR4iWBS2FRKWZApy3At2sUpoVCQSNFguE/nAUaXjkvn4ZhlaESEL3R1T+Eq
	 i7z30dkrlepWuH8F2unmgFQuHwkM+X/NQf2vE50/m5dPU/mWV2I6YotyrUuOvUPwjfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424108;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ds410kLpEcR+A6clBKEKapG9+tFBC/CUIt2YXWuBBvY=;
	b=q363OQkLNJeb9cDWnkurqUN+M2WUJC3tCIifjADo0OU0qfPCahWlqFoX7CA5Igcb2oha
	 up+fSKr0JtVlOgFEzYalaAcYQpZSWmkoBjuI3SAjzQ1Da+XrpFStcBU+/R8RjCaCNpXJU
	 y/fUwaC1ithylKqNRTMDtTH+Y3wohS1eqUS2voeVa9GXFIfv/baP97LGmOlW9lcr5AQfP
	 gRDjcpvbwstI8AZveyVjM0HyqpIIr0V+AneS6+UYTqpyp+g7CRdxSCHsRgwhInjelGGLm
	 A9WWvyaAZuBMZnQJdNwzNB3gt6+n/vLHN69kSYzbo8SG4DoDzxmBqz4dV+gp7yirD8w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797424108;
	bh=Ds410kLpEcR+A6clBKEKapG9+tFBC/CUIt2YXWuBBvY=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gn7RsOt8AvMiyfgnE7JU/hygxGS/NOtvLRZNeRZOrsLOvRs7gxJOx3R7cM8Qjw4pQ
	 sJIXoNyBhmKUgJ5s1aLv8dAjUytM/dniKd4db/5nlQW1hVDapaKl85hxfPDtdPVaGg
	 Ste3cGaTVh/LzJIF+dup9kImR3r/SFoBjxynnM1VrBy2GO9X4aICq3CMe1e2TyihZu
	 mJM1f+pyz7wFSuJa7MwLeWMh5LXeJAihN+n9Gw1YV1Y3LkewYKd57TZfemc09r4NMc
	 fKAniH2yHFtEDIjDq9EyBkcydtklaW+EqnvCChHtRsOim6XqOLOLBLj8Aj/NgWTDYw
	 3MTnK8KFGSm7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB399820C2;
	Wed, 16 Dec 2026 12:28:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id ABD674AB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:28:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 91B55406A4
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:28:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KpQtklseuCyF for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 12:28:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C9CE34068A
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=aoqmzSsg
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C9CE34068A
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797424106; x=1828960106;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Ds410kLpEcR+A6clBKEKapG9+tFBC/CUIt2YXWuBBvY=;
 b=aoqmzSsgmLD1w5MFeGxxf1slqKsh1pwrJRKKN7fsdNSJLP26z0571wBL
 o/xttDbkA9D/N3gpQvqkraJx9p+HZ2KFkkqWlb69PTP8TtONYttITN856
 +ahNk8hbQJKBnvP4y3SW7qq8NDlA+cVAliBE5ePJfzMA/JZcaJ5vFzyeV
 c11yCHtHqg1++/ycOFlPJL/HptYqBwnw+gkygmuGsqTFG4G4ppb2QmdPz
 B/dbpd6Lj55R8GfgpbKa3PGbPEoIZSwkSRt877xbw5mt+L6LYMR9VD0It
 joQoDz3A3b6Rcamu5yuxFcEUcm3dlzTux5PaCxwgA4pa4+hcIPrO8foxy A==;
X-CSE-ConnectionGUID: KlBBDch+Tz63GJUwAVqQ7w==
X-CSE-MsgGUID: VmYSJ8ofRJujsNiVqAScQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6509570"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6509570"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:28:16 -0800
X-CSE-ConnectionGUID: GIkTNperRM2b6+9PnMgxrQ==
X-CSE-MsgGUID: OZxuRW1XRzusqFmbSfEBVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17491093"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:28:15 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:28:14 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 04:28:14 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.5) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:28:14 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by DS0PR11MB7901.namprd11.prod.outlook.com (2603:10b6:8:f4::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Wed, 16 Dec
 2026 12:27:59 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 12:27:59 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: Antonio Quartulli <antonio@mandelbit.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Janis Edvarts
 Lacis" <janislacis06@gmail.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, "Kurt
 Kanzenbach" <kurt@linutronix.de>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, Heiner Kallweit <hkallweit1@gmail.com>, "Joe
 Damato" <joe@dama.to>, "Rafael J. Wysocki" <rafael@kernel.org>, Sven Auhagen
 <sven.auhagen@voleatech.de>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "linux-pm@vger.kernel.org"
 <linux-pm@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net v9 5/6] igb: keep the stack's Rx queues that still
 have an XSK pool
Thread-Topic: [PATCH net v9 5/6] igb: keep the stack's Rx queues that still
 have an XSK pool
Thread-Index: AQHdjUffjByFuqXlukOeB5JO6cmVP7dflaAQ
Date: Wed, 16 Dec 2026 12:27:59 +0000
Message-ID: <PH0PR11MB5902D8EE445E7180EC24F684F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-6-antonio@mandelbit.com>
In-Reply-To: <20261216102346.2580138-6-antonio@mandelbit.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|DS0PR11MB7901:EE_
x-ms-office365-filtering-correlation-id: 7c9c7e1c-891f-4802-8a57-08df5b700532
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|38070700021|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: s3mRuKNSIcV99YTx86n0kvY/Xvrvm78b+xQTquy9mdptBTgHD2w9TLwYSUELqHhl43ykHmFxJjJIiv2ICaJWoRsCyxwFfV8wFnQrGyyYiOtjGHePfRqQ0KIH3BrrP1g5yI5+Hhk8NQKBvS6/Ghup2Svk6uipr//Wi6kO/flP9mHMFnzpIaXzGtC5wah+tUsgUlqQv9sxi+PRchgKugpXqoxHInMNN+bY3axrl4wwP9N79Il+kRa87+EWqL3qG3p5xpH1Vt/SflJz+kJb9/CTUsq0FnuQU+3eFz5hAjE9fmums5QG/r/qKkTR/nOIFkMYTEc/tJCqZYiHCjRteUrIOzprPuy2dWafhYST156YHTxMTJqvwAqs5JSHSbQOjZ8ZVZgIcfLXUrUNvsd0NOhKPPZ/F2Yj6bFee6xIATita3OBUdXqbYyROZrhMRFvBKfuPt7shHIcaU9Wx3lFUoyPJGMuYEe3Xl9fQn6UKAmltB8i1lNhPVk9Ipa1/psRc/fkGDkNzTRrw2gdsjqppkCVuk8q2EwduFu8XUlZHIdl5K/ijyHvaJFddZWw/obyPGAviwm7NlvsVKFG80pwrgj9yZ+B1lAERKtc+XDQb5aJ3w/HA5Dd9Ef8NlJEo14W+Cfi2ZFKS9c/N1Xm/S+ui2OartzoYYTM9tbPpXN7d302TsIFtjeylLljzDC0kWtV04AoZwvK80mT6Tr71HpZaKGpP3xtsVEDIYqf5CyttJWaUuQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(38070700021)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?s9n471w5dIkc4HCTEi7Q7vyrmTU0SINDtAi9GWWtyGxJ2JgxmhWGArH10Ote?=
 =?us-ascii?Q?ye0e312gV/ylc28F1hd7+norBW8p6VSrDGJQOF6hwI2UAW1BzIsinX2YhcDN?=
 =?us-ascii?Q?TOAWTF5yUMPrOarDfNX0oJPHF8jL8v67R1IvXHqUaed3nVaQyf8UvNEl0KCk?=
 =?us-ascii?Q?vnDvHJnIMKjxvpjRaHExE/4qktJl3bXCysLjOqhgK98yVAsmNfiG5XPI1oe4?=
 =?us-ascii?Q?5ymiqbWQeB2Alb0tr8RyguYB1k9VHvI2C3jRaHXLudLYwnQ8B6JkUZf1n7/f?=
 =?us-ascii?Q?hzdcXyZFMX03trtm4lw76xg1XrGcLcdgrpf+4HpZgYuv6woLpc3uSJLskPCp?=
 =?us-ascii?Q?W9QhGhxs45eyNQM+wesJH1pN6hnveW1kULyXdoWLA0763N9AHkIqzy01frLx?=
 =?us-ascii?Q?Tn4ypWXXkViNrjhpsAepmyh8toIa4px5IEMBNr5oJnxsFggTT5inzslLURy+?=
 =?us-ascii?Q?K2BfBdcJzX2pjeAUNottnuMLMoOI8kcN2V9IG9kl47mt4e9CytIkLZ8JOK1k?=
 =?us-ascii?Q?1GQ0ulEGDwP2GhBM8psJR6my7VuRnqVHDKnkY3wB9h5sKssQtjkbRK8ENe57?=
 =?us-ascii?Q?2v1zb7HQOMseFFxeiKAg/P9ChBZpCqGNWJnUWd9s7HmoECSo1iuSbz2+s3NP?=
 =?us-ascii?Q?A4kP7MypxQNiHwHbpv09vt1AoZjLeL6RQG8Vm6Yc+MAuio9K2qJREXbp64WV?=
 =?us-ascii?Q?bh6ewd4P6uhVb/54qgJGLnoB4WX6jnXzbO/XbbAUwWgDf5mxuNVLWLUwR8/T?=
 =?us-ascii?Q?lkrCQ1jw5JG6lmaJgB5FeP637Ck1ZNuKVyEeF/jjfTXwMjrc7Qi7KwRzSauM?=
 =?us-ascii?Q?K2ogrxwMmzREmJCiRjuYplq6a0cz7eszFp/WTO/k9+WltOzHK5YYz4vZSROz?=
 =?us-ascii?Q?CE4xNC2XesDSpC+LRlkAhsHYSAQu1BRM12FqpT5Nz+Ihc1CCZUYU98hn6eCk?=
 =?us-ascii?Q?ogf5+BcdN2kR60qNJ3ppI+hsYR4xV9KidIGk691juoGcpVqmZc7sISK36jC1?=
 =?us-ascii?Q?DXBTAl6wllqaamV9tBrJaV4TvFIlZFCbw1vMcxsFjTz98QDc2RafN42zmYrn?=
 =?us-ascii?Q?tIAFgCez0zpERRXwVKwmheTjxNmGUZyJDPFEFleU9uNqYNWhVzncvdqFXDZY?=
 =?us-ascii?Q?3hwC/f6c3VknV1s11PdOc1NEInQGb6eUm44LGq3BVSARhNUwiei5BN8x//yj?=
 =?us-ascii?Q?YH8UVy5rocSGiwYwzLgTX9Wf4aDUIqjCe8+ldr2icQHtsVXinUdLZBvtk0bh?=
 =?us-ascii?Q?x5XXyg6HjZEPvkvnq7ao6O2vEoEDrNxrcfC3ODAKqI5inB8vqr0fFeGIMOS8?=
 =?us-ascii?Q?RPtTr0fL/dqogYe+PVNFqMJLfP4+QFCgX9KcS4jH0MLIu00RmzGIm8UZbfav?=
 =?us-ascii?Q?IR+YEHSm3qICHl0z/mhGTP4zuu6A20+9+DfKV75BA7a88CHj2+nHRyAVg9IG?=
 =?us-ascii?Q?XliYm3rcjykNqzpQW7gpYIIMETf9962NH1DUcGAcuUAiIoWE/N1PacDjA5fD?=
 =?us-ascii?Q?DOjqHv/PsPr9TI5jlFgPTNsBk2smBeRr9Bcs2gfxqj/hTEF5nmbDrC4jljKL?=
 =?us-ascii?Q?6XNZ++LWP6n4BWotO4w/jZ/nqypNfC2FJ/qduYOZNW8uL1VQ9uYGoeMgIGi0?=
 =?us-ascii?Q?cgYV+NYTlVMe5A3Rtvc5+6p76r/z+N1lXpl3+P9naD55ZkMeP3Ms5KsGdjJ6?=
 =?us-ascii?Q?QeGCAkHDyZOxE+/Rgq6LPwziAD3BMz6k0HffE/CEFTng1rB30WDfDwotGG5t?=
 =?us-ascii?Q?LEZrs42qZg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: EULdphtX0R+Q1fzkiB2x4MXPaqm0xnoXPPZh16PGfrYpc5vMUdg9qBiuj4uUWHp0m6ZSfmqrO9L9NOH8EdA/JPh5CtVTOcerYr+TuaKHJhoohVAVEcQRetpfdP6kSMUy+14qK5Y8pcLY7tjRs31OVDAn3j8njXt24as6GjDgIhKCclqBZtWAeXeRJErkEjZ2IbB88aAcLOXoj+Zil160J5sWyNNxwg16Cx+WS8tJroo+nGqaRGqVL55f5+xh4kVLEH4TNYZBwNy+NUbtgIiN4s9ov0YRy0rJYKz33LvdjIaYwIWQ/DgDWoCvhYRhSD9qF4LbGXGgMLK6yHkJGtS+Fg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c9c7e1c-891f-4802-8a57-08df5b700532
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 12:27:59.0683 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DfijfIBZVaC/G6nVGFaDB6LA2bTcjCm8Fo63yqUgNMPCm3iyTphH/KJ0cEm4bUv0Gtl8H7TsziqaX/CerA0Jj0mTbWWxU6IG7nKr5O5P2cc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7901
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Antonio Quartulli <antonio@mandelbit.com>=20
Sent: Wednesday, December 16, 2026 11:24 AM

>When igb lowers its queue counts by itself, after a fallback from MSI-X
>to MSI on resume or when enabling VFs, xsk_get_pool_from_qid() doesn't
>find the pool of a socket bound to a removed queue anymore. Disabling
>it then fails ("Failed to disable zero-copy!") and the pool's DMA
>mappings are never unmapped.
>
>ethtool refuses to remove a queue that still has an XSK pool, but igb
>can't refuse a VF enable or a resume fallback. Keep the real Rx queue
>count up to the highest queue that still has a zero-copy XSK pool
>instead, so that the pool can still be disabled, and lower it at the
>next open. Copy mode pools don't need the driver to be disabled. The
>Tx count follows the device: an XSK pool is always bound to both an Rx
>and a Tx queue, and the lookup finds it through the Rx one.
>
>To disable the pool of a kept queue, whose rings may not exist, it needs
>"igb: resume the device before changing XDP or XSK settings" and "igb:
>don't touch rings that don't exist when disabling an XSK pool".
>
>Tested with the 82576 emulated by QEMU and a zero-copy AF_XDP socket,
>bound to queue 2 when enabling a VF, and to queue 1 across a runtime
>resume forced to use MSI with a single queue (with a test hook): closing
>it warned and leaked before, not anymore.
>

Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
