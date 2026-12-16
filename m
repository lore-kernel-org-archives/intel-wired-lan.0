Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5454D606A324
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 12:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wsH1RVIO;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KU4dpFKb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 30A2082124;
	Wed, 16 Dec 2026 12:13:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pX6qCVizer8F; Wed, 16 Dec 2026 12:13:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0042D82125
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797423237;
	b=WpdW8U/HDogWGA1EuZjiv97NJnLK0aYTBre40zTJfrkisqjCbSWnAEla9O6EvlDEaGdH
	 vufOMACA71F2SDhhCf7Oqtjm0EcggdEmQPxpWD3bXWIv6NGjD972abEmK727Vls9FPVKI
	 GYMNMO7UFI3YSmwryeYDFzGsQI5HI9c5Rq6iV9EfIV5qCNjJ2RW+DeQvYMPr6bXSSMvWO
	 zcQFhAl434boB3D6NfEHhVlEcaza7Q+oYQRFxT4W+E2F8JvAZ0xa+5tlaTaLFuluuTUlk
	 +7d3+1JLMm1bpep5ui5TJ+kwvurCTSWjrQX32VXqqjNdRk4YWTUffq6DLAE5xAKDPHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797423237;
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
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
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
	bh=xddFGmR74a5E0dLmG/Es5U1epam3AKJSRHNkaGjrrc8=;
	b=b7LTP96/JXFyA0ad3Im2zjHdkCQhnOE7hM2n0gl0JSaWJJI1kGCT3l6FpH8yBz/DxYQM
	 m2MVGNQqVwZR1FUja36n2rdm0BmKalod8v4suowPR/+KSt0HhqNUR+AdA2uT39dSwxf8I
	 XONPIVlL7ROI8ZCrFkYuVnZV09lO7ufD4ab/ZDOoUXiF3enwMDTxsbXgUzF9WNcpTp6xp
	 MTkPO+tiyzY1gbliVx5rfa4BbZnmQZH4L5flQtxgvxSRgAPIRU0b+CeFvThUpRKETVOk7
	 fKpEkua2mi0Ay+ZM8Vgfyj1fKVDd3i50J/CVUPRpTXX1hSD3AoTgF64QVB0PLxm/3Aw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KU4dpFKb;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797423237;
	bh=xddFGmR74a5E0dLmG/Es5U1epam3AKJSRHNkaGjrrc8=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wsH1RVIONWJEuvRWkZyimZEqbDTCd91dEnUd6kamyM2IJJprTqMlhpJ3q5BAoLSH3
	 hfllVGRAHlJW93mt2Tj3Gn6wGgsk8C38ov/kwiJmzmw3tXtxe78v4HURA8kmBGfPTO
	 6iFg+YfygM3o9WCj6ppYlnPYcC8O/HFuxvikYFGNnprd7W/szgZOf5wiZ07Dwo3DbU
	 9g62pm1RNj/8YI0094ay8G0fiUhM5w76DHeErMV9b/GfTuZ+rmeAlHdG4rme3ltrdt
	 UZW6Dgz9skscdbBARzh22sE229TJ/2SPuvicx59SHazP7rV9TfsUQUhB8uEbByPQe+
	 hfoCK0nraqLDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0042D82125;
	Wed, 16 Dec 2026 12:13:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E4DB64AB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:13:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D2D5C82125
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:13:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xbU74aoo6YqX for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 12:13:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 410AC82124
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=KU4dpFKb
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 410AC82124
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 12:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797423235; x=1828959235;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:mime-version;
 bh=xddFGmR74a5E0dLmG/Es5U1epam3AKJSRHNkaGjrrc8=;
 b=KU4dpFKbf/S4jr6fdnPHpertmpk8ZlpxcH+IXLUAqddn+fKI7eLr9MuS
 C0b1VpmzHwzRPQbndZ68m3bjmyNc0XOXQcYStxJBOjyOJTkyRXAM3pCD/
 QBVjqX9BxVkxsgB+52do8FD5IdSjo7/9l/kc288Co2fdCmHZzD7Tixjl+
 ZeDPq8vfpt4r6e3wvDaPaidRexlx3dvC7IRwjqRkq0B2YVNaizcoBvt6U
 9l+gOJykIcv1OZwfdUCaSe8iGZ2Y3iUAlWFRVMjYNH6DjjBoPn3kzGMba
 6gKjifVQY4rDnNbZGMmHZwMfJhJnSkNncY1jY0gYeO/acHXC4T0/Ps1QP w==;
X-CSE-ConnectionGUID: Nax4XwHzT12HjUDU+HlZQw==
X-CSE-MsgGUID: VcG3xXw3QTexeQqe6ktmAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6411327"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208,217";a="6411327"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:07:14 -0800
X-CSE-ConnectionGUID: a16wJ+rzRAeu2CFz9st8SQ==
X-CSE-MsgGUID: 6qKJiRf0Seaupbam6A1gyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208,217";a="18002122"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:07:14 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:07:13 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 04:07:13 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.8) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:07:13 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by DM4PR11MB6501.namprd11.prod.outlook.com (2603:10b6:8:88::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 12:07:06 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 12:07:05 +0000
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
Subject: RE: [PATCH net v9 3/6] igb: don't touch rings that don't exist when
 disabling an XSK pool
Thread-Topic: [PATCH net v9 3/6] igb: don't touch rings that don't exist when
 disabling an XSK pool
Thread-Index: AQHdjUfsjujKehC4GkCqr2arwo5tYrdfgq9w
Date: Wed, 16 Dec 2026 12:07:05 +0000
Message-ID: <PH0PR11MB590273EC3E623D160E504757F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-4-antonio@mandelbit.com>
In-Reply-To: <20261216102346.2580138-4-antonio@mandelbit.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|DM4PR11MB6501:EE_
x-ms-office365-filtering-correlation-id: 0585b227-8d72-4dec-2ad6-08df5b6d1a16
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|56012099006|4143699003|261009223027099003|8096899003|13003099007|38070700021|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info: GnvjhxdVr2Tz+7D4xEvqFpjY1QCR7XH8Iuf7Tdo1I0Onr6hoP79stw9UujmOWUIsePgK21Fa7LY82JadvRebTK8DCcD/ls/pEBcsYO4XZxCDNG3GP90FoehsQXp1bLyj8w5D1s1mtmH1jnGz7m2mpkS8OtpNLNkQ2vAorybIQK9RUYRQHZADb7tDxXCbD4JBzYc9jhGl5xLh5w+XC43/nH3a7UQN0Ie+Fu8VvAkYuh9zRHcMGiLKJllHCQ5HX4o8fC12HCJmSbKS9j+T7LtDXRdFG6JQTsEShg3OwQEkHSkLYydmMje+nPqvUpWFO1LBukLX9a9vf43RxmFYMC6ySeuXR8BdgzRioDeK+5iNsBnLlj8G6kxX7f29OGgtNiGSWR+mfOfjHRYTT+gFD+tpGtJFKdgC/mduvIWue9dkfh59x3MzsoKFviWHwQDF1JA2tNB6R2llZnINURn2avu4Mp7GmQl7aElkYDYVAHKGQYjlaDCutZz1O/YpKWy6yLXJPU5IrAWYVzGyJr8i1QaGn/bcC5nfzZc0ZQ2eb85xBeN57iFLyWbdB9bisvsJ9N3w6RJoP+OxF7hBgZ0+1spZH2fmwPjHWHubEBPtiVxC1RqDjvVe6cinH2Ag7hdI0/w+LkstWtgRDCBA3WI6FeCC+EnLSgnsptJgdP1VgboVc9k=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(8096899003)(13003099007)(38070700021)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?A/ouJPZO/zrzgvJv24oYZ2qWctVjIeE5nrV2AVCxCQpXrtPlhh4dwxlrVGk+?=
 =?us-ascii?Q?w9/mXL1RZv5YGVwHcXufHTVrG3W0nsn2R7WCbiHOvMcXFfT0mQIk/m6dgi6j?=
 =?us-ascii?Q?DefUJdgauuT9t1mqwiz0/e6+aav7exh09tXmDykeSgkw4nTVSCwDi50bxGAN?=
 =?us-ascii?Q?1e4W7rtU4PlySVDHUim+NXKa3J1bv1tjZ/UjJ3a41er62puZXOlxwK0ExSy/?=
 =?us-ascii?Q?g+91ja8u3Orf9io4Nldi4lAGHma7K7vz4gpZz8CZZeNRaBsAY9meXPhZpykx?=
 =?us-ascii?Q?zG+Wrw55ZW7sWFf/mwUIZen1mPAOoRChzktqXCruMcSb31IKGi/CvFNU7MZ3?=
 =?us-ascii?Q?Ee/IzogIfZNpIuaYNh9o4nIR9t0LiDLVh4sT0VqejF4HOoSHSJ5LKMFYlFDP?=
 =?us-ascii?Q?TVjcxxoE816FMjc1RXYT7MOxriE65K753mGv2anWGqHMAoDdKX08OXY84lFc?=
 =?us-ascii?Q?UiDEX47t8BBMiOyjr+Q46dp+JAzI4xvLqZCGvzoZ/hWmFqBRTz/8mHXCJ13f?=
 =?us-ascii?Q?0ex5jr4DdHSF0zxdk2HX9r8sslBxtJBLEFMyZJUsUMB1zoScEJN21yMPBYTm?=
 =?us-ascii?Q?hxMevbf2WvNCLTIXuAUsZpAOSY3MKAlEEIqCGlUoksmDHYDbjD8XCpCOshZq?=
 =?us-ascii?Q?6S+2uFqHV5OUflMfioqEH63zHjp4+fY62jU3+K8MH+Zv55DFdroM+r/9djcA?=
 =?us-ascii?Q?o0Px6BevUkOZdUuVKpKswizouOh40NvYsfXhBXyJ4ZzIHMyFduUeGKloe6Mr?=
 =?us-ascii?Q?7sHFInKI231uglIutLu05hRcfPVj1ceX0i3KsIY9QrW4rDVCLrxd1PWgGICx?=
 =?us-ascii?Q?/qtchCjPQ2r25elqxMBMbqlwCbvGAF0w1R8BER7jEM76JtVSh9PS+ZgftmVj?=
 =?us-ascii?Q?7u272DcnN18k8ShnWrPObQVeoCRxGdYCqdlYgCXy3B7OTW1ra33ExBRNAboY?=
 =?us-ascii?Q?HwvepCjNJNipomcsBcRHj9uwO8VRBSY/zrC1hL9l6dvYnjtkNWelV3wuLQnA?=
 =?us-ascii?Q?voXYf4sVkpiDvXjl50gMGrRxqQwvjrBCaioWgedosY41EEUTVvIL1e24sFRW?=
 =?us-ascii?Q?EBh21X4FBmcdQumO3UbzIgEV99ePdw06Rd1d5qpA6dCob/h5LFXutyMCykYY?=
 =?us-ascii?Q?Qy9N3DCEE2xVf5g1hfel+f8HjoNzQL7+mFa8WcA1TkXT144YeTe1/HZVz8iB?=
 =?us-ascii?Q?mQT777BcoUYKJ0bhDbi0pcDiJLvnCO0cFDxAAlWNowmA1+KfafnGHNj3jeJo?=
 =?us-ascii?Q?/TIlahmJPCV6x+Lztc+nMyVZsq2eJ92F5Gi4E+V0i16PIJBxbI+VqK3O5RQ6?=
 =?us-ascii?Q?xu56crG1d0G2XVrSowfM3ybFV8bMCeWqO7PuE9yC/B19clQFo47KpHSCrO8J?=
 =?us-ascii?Q?kQo55Sbb1Gv0ZMgCAja2xeBNzVKlOnTgwBsDiMIXWtLMrovpoi9yL+o7ik2m?=
 =?us-ascii?Q?tHcBGbRyW9vQUaUPGwylg1oXrgT2APLoGtcvVAjOYGnN9zQ6ITwv6KY7/RKY?=
 =?us-ascii?Q?c74BMix81r5/S5TfMP4YD4RLIhWX5j+l6LzO6UlLULYWD+LCQPOe5XbVVanJ?=
 =?us-ascii?Q?ZGWSGySuj+kh/EDLIUnU14czPXTPUA2bWfZGMTssYHWAJS4oAPIFjkDbcTeG?=
 =?us-ascii?Q?1gDw41aSlr9pY48mtGcbvt2pJyAQ1xVyb7n7h4Am7WVDGBqFT9LQKT5PFwe/?=
 =?us-ascii?Q?D0Psy9ClIjV7cZG5zmwQoxBlEcoXxXf21wh5ix/CVOnrplY27HlhtOIGTrgm?=
 =?us-ascii?Q?jj1m8vQe8g=3D=3D?=
Content-Type: multipart/alternative;
 boundary="_000_PH0PR11MB590273EC3E623D160E504757F05E2PH0PR11MB5902namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: UFnuZ73oh36lVj2xinROReFC4n5hVahyhC+vz/u7Pj1zuQnElYY0FDibtQUO+vwCae7MD3i0XPtMnyuU8RTnqUqRJT/NV4WpFm5wGChMvMY3Po890R3e/69OrQ89CjBMBZtktf9jhcQNZ3oKU0FgGgmhipn06FuiYykHmm9LKnPXMknFgITLEi0jUi3CuhhWbneaJ+Li9CVeFpGwe6pY4WrGw05RoGDPrx8xdh9F5pRCc3KmTHYbkLusFBlKD93kbEirKcL8QzTEByT0CD84o0oW0/K8f6ABpi4eypB5CnBzGY7Rf8Kn7FTibKIk2Sr2pHnF8IyUrFl1BDD5nahH/Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0585b227-8d72-4dec-2ad6-08df5b6d1a16
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 12:07:05.7097 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5gedih8TifuHlB/OcmbMT3bOZGUrTBv993n0KijqE+1YkD7ZKrm8ei94NLCwqRh8zmqmb1NV3Zgifbw6/1L9FVbL9bW5ym1QZwN6o4xDCJ8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6501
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_PH0PR11MB590273EC3E623D160E504757F05E2PH0PR11MB5902namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

From: Antonio Quartulli antonio@mandelbit.com<mailto:antonio@mandelbit.com>
Sent: Wednesday, December 16, 2026 11:24 AM

>xsk_get_pool_from_qid() checks the queue id against the stack's real
>queue counts, which can be higher than the number of rings the device
>has: on 82576, enabling VFs leaves a single Tx queue while keeping two
>Rx queues. Disabling the pool of a queue bound before enabling VFs,
>e.g. queue 1, then passes a NULL Tx ring to igb_txrx_ring_disable().
>
>Only disable and re-enable the Tx part of the queue if it has a Tx ring,
>so that the Rx ring using the pool still stops using it.
>
>Tested with the 82576 emulated by QEMU and a zero-copy AF_XDP socket on
>queue 1: closing it after enabling a VF no longer oopses and the Rx ring
>no longer references the pool afterwards (checked with a debug print, as
>QEMU doesn't spread traffic over the PF queues with VFs), and without
>VFs queue 1 keeps receiving after the close. Not run under KASAN.
>
>Fixes: 80f6ccf9f116 ("igb: Introduce XSK data structures and helpers")
>Cc: stable@vger.kernel.org<mailto:stable@vger.kernel.org> # 6.14+
>Link: https://lore.kernel.org/netdev/20261116153041.3002666-2-antonio@mand=
elbit.com/
>Signed-off-by: Antonio Quartulli antonio@mandelbit.com<mailto:antonio@mand=
elbit.com>
>---
>v9: only about the missing Tx ring with VFs: the runtime suspended case
>is now handled by the previous patch, which comes first (Sashiko);
>dropped Janis's Reviewed-by, as the patch changed
>v8: no changes
>v7: no changes
>v6: the message and comment name the runtime suspended case instead of
>the MSI fallback, which only reaches this check with patch 4 (Sashiko);
>no code changes
>v5: the message also mentions the runtime suspended case (no code
>changes)
>v4: also handle queues with an Rx but no Tx ring, as with VFs (Sashiko):
>tear down the Rx ring and skip only the Tx part; tested with a
>zero-copy AF_XDP socket; subject was "don't disable rings that don't exist
>..."
>v3: new patch.
>
> drivers/net/ethernet/intel/igb/igb_xsk.c | 30 ++++++++++++++++--------
> 1 file changed, 20 insertions(+), 10 deletions(-)
>
>diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethern=
et/intel/igb/igb_xsk.c
>index 39c0858..23ce4ee 100644
>--- a/drivers/net/ethernet/intel/igb/igb_xsk.c
>+++ b/drivers/net/ethernet/intel/igb/igb_xsk.c
>@@ -31,15 +31,22 @@ static int igb_realloc_rx_buffer_info(struct igb_ring =
*ring, bool pool_present)
>            return 0;
> }
>
>+/* With VFs, the device has a single Tx queue but can have more Rx queues=
 */
>+static struct igb_ring *igb_xsk_tx_ring(struct igb_adapter *adapter, u16 =
qid)
>+{
>+          return qid < adapter->num_tx_queues ? adapter->tx_ring[qid] : N=
ULL;
>+}
>+
> static void igb_txrx_ring_disable(struct igb_adapter *adapter, u16 qid)
> {
>-           struct igb_ring *tx_ring =3D adapter->tx_ring[qid];
>+          struct igb_ring *tx_ring =3D igb_xsk_tx_ring(adapter, qid);
>            struct igb_ring *rx_ring =3D adapter->rx_ring[qid];
>            struct e1000_hw *hw =3D &adapter->hw;
>
>-           set_bit(IGB_RING_FLAG_TX_DISABLED, &tx_ring->flags);
>-
>-           wr32(E1000_TXDCTL(tx_ring->reg_idx), 0);
>+          if (tx_ring) {
>+                         set_bit(IGB_RING_FLAG_TX_DISABLED, &tx_ring->fla=
gs);
>+                         wr32(E1000_TXDCTL(tx_ring->reg_idx), 0);
>+          }
>            wr32(E1000_RXDCTL(rx_ring->reg_idx), 0);
>
>            synchronize_net();
>@@ -47,24 +54,27 @@ static void igb_txrx_ring_disable(struct igb_adapter *=
adapter, u16 qid)
>            /* Rx/Tx share the same napi context. */
>            napi_disable(&rx_ring->q_vector->napi);
>
>-           igb_clean_tx_ring(tx_ring);
>+          if (tx_ring) {
>+                         igb_clean_tx_ring(tx_ring);
>+                         memset(&tx_ring->tx_stats, 0, sizeof(tx_ring->tx=
_stats));
>+          }
>            igb_clean_rx_ring(rx_ring);
>-
>            memset(&rx_ring->rx_stats, 0, sizeof(rx_ring->rx_stats));
>-           memset(&tx_ring->tx_stats, 0, sizeof(tx_ring->tx_stats));
> }
>
> static void igb_txrx_ring_enable(struct igb_adapter *adapter, u16 qid)
> {
>-           struct igb_ring *tx_ring =3D adapter->tx_ring[qid];
>+          struct igb_ring *tx_ring =3D igb_xsk_tx_ring(adapter, qid);
>            struct igb_ring *rx_ring =3D adapter->rx_ring[qid];
>
>-           igb_configure_tx_ring(adapter, tx_ring);
>+          if (tx_ring)
>+                         igb_configure_tx_ring(adapter, tx_ring);
>            igb_configure_rx_ring(adapter, rx_ring);
>
>            synchronize_net();
>
>-           clear_bit(IGB_RING_FLAG_TX_DISABLED, &tx_ring->flags);
>+          if (tx_ring)
>+                         clear_bit(IGB_RING_FLAG_TX_DISABLED, &tx_ring->f=
lags);
>
>            /* call igb_desc_unused which always leaves
>             * at least 1 descriptor unused to make sure
>--
>2.56.1

Reviewed-by: Jedrzej Jagielski jedrzej.jagielski@intel.com<mailto:jedrzej.j=
agielski@intel.com>

--_000_PH0PR11MB590273EC3E623D160E504757F05E2PH0PR11MB5902namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Aptos;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	font-size:12.0pt;
	font-family:"Aptos",sans-serif;
	mso-ligatures:standardcontextual;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:#467886;
	text-decoration:underline;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:"Aptos",sans-serif;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;}
@page WordSection1
	{size:612.0pt 792.0pt;
	margin:72.0pt 72.0pt 72.0pt 72.0pt;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"#467886" vlink=3D"#96607D" style=3D"word-wrap:=
break-word">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">From: Antonio Quartulli <a href=3D"mailto:antonio@ma=
ndelbit.com">
antonio@mandelbit.com</a> <o:p></o:p></p>
<p class=3D"MsoNormal">Sent: Wednesday, December 16, 2026 11:24 AM<o:p></o:=
p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">&gt;xsk_get_pool_from_qid() checks the queue id agai=
nst the stack's real<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;queue counts, which can be higher than the numbe=
r of rings the device<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;has: on 82576, enabling VFs leaves a single Tx q=
ueue while keeping two<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;Rx queues. Disabling the pool of a queue bound b=
efore enabling VFs,<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;e.g. queue 1, then passes a NULL Tx ring to igb_=
txrx_ring_disable().<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;<o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">&gt;Only disable and re-enable the Tx part of the qu=
eue if it has a Tx ring,<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;so that the Rx ring using the pool still stops u=
sing it.<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;<o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">&gt;Tested with the 82576 emulated by QEMU and a zer=
o-copy AF_XDP socket on<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;queue 1: closing it after enabling a VF no longe=
r oopses and the Rx ring<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;no longer references the pool afterwards (checke=
d with a debug print, as<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;QEMU doesn't spread traffic over the PF queues w=
ith VFs), and without<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;VFs queue 1 keeps receiving after the close. Not=
 run under KASAN.<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;<o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">&gt;Fixes: 80f6ccf9f116 (&quot;igb: Introduce XSK da=
ta structures and helpers&quot;)<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;Cc: <a href=3D"mailto:stable@vger.kernel.org">st=
able@vger.kernel.org</a> # 6.14+<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;Link: <a href=3D"https://lore.kernel.org/netdev/=
20261116153041.3002666-2-antonio@mandelbit.com/">
https://lore.kernel.org/netdev/20261116153041.3002666-2-antonio@mandelbit.c=
om/</a><o:p></o:p></p>
<p class=3D"MsoNormal">&gt;Signed-off-by: Antonio Quartulli <a href=3D"mail=
to:antonio@mandelbit.com">
antonio@mandelbit.com</a><o:p></o:p></p>
<p class=3D"MsoNormal">&gt;---<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;v9: only about the missing Tx ring with VFs: the=
 runtime suspended case<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;is now handled by the previous patch, which come=
s first (Sashiko);<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;dropped Janis's Reviewed-by, as the patch change=
d<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;v8: no changes<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;v7: no changes<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;v6: the message and comment name the runtime sus=
pended case instead of<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;the MSI fallback, which only reaches this check =
with patch 4 (Sashiko);<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;no code changes<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;v5: the message also mentions the runtime suspen=
ded case (no code<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;changes)<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;v4: also handle queues with an Rx but no Tx ring=
, as with VFs (Sashiko):<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;tear down the Rx ring and skip only the Tx part;=
 tested with a<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;zero-copy AF_XDP socket; subject was &quot;don't=
 disable rings that don't exist<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;...&quot;<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;v3: new patch.<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;<o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">&gt; drivers/net/ethernet/intel/igb/igb_xsk.c | 30 +=
+++++++++++++++--------<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; 1 file changed, 20 insertions(+), 10 deletions(=
-)<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;<o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">&gt;diff --git a/drivers/net/ethernet/intel/igb/igb_=
xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;index 39c0858..23ce4ee 100644<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;--- a/drivers/net/ethernet/intel/igb/igb_xsk.c<o=
:p></o:p></p>
<p class=3D"MsoNormal">&gt;+++ b/drivers/net/ethernet/intel/igb/igb_xsk.c<o=
:p></o:p></p>
<p class=3D"MsoNormal">&gt;@@ -31,15 +31,22 @@ static int igb_realloc_rx_bu=
ffer_info(struct igb_ring *ring, bool pool_present)<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; return 0;<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; }<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; <o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+/* With VFs, the device has a single Tx queue b=
ut can have more Rx queues */<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+static struct igb_ring *igb_xsk_tx_ring(struct =
igb_adapter *adapter, u16 qid)<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+{<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; return qid &lt; adapter-&gt;num_tx_queues ? adapter-&gt;tx_ring[qid=
] : NULL;<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+}<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; static void igb_txrx_ring_disable(struct igb_ad=
apter *adapter, u16 qid)<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; {<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; struct igb_ring *tx_ring =3D adapter-&gt;tx_ring[qid];<o:p></=
o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; struct igb_ring *tx_ring =3D igb_xsk_tx_ring(adapter, qid);<o:p></o=
:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; struct igb_ring *rx_ring =3D adapter-&gt;rx_ring[qid];<o:p></=
o:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; struct e1000_hw *hw =3D &amp;adapter-&gt;hw;<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; <o:p></o:p></p>
<p class=3D"MsoNormal">&gt;-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; set_bit(IGB_RING_FLAG_TX_DISABLED, &amp;tx_ring-&gt;flags);<o=
:p></o:p></p>
<p class=3D"MsoNormal">&gt;-<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; wr32(E1000_TXDCTL(tx_ring-&gt;reg_idx), 0);<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; if (tx_ring) {<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; set_bit(IGB_RING_FLAG_TX_DISABLED, &amp;tx_ring-&gt;=
flags);<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; wr32(E1000_TXDCTL(tx_ring-&gt;reg_idx), 0);<o:p></o:=
p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; }<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; wr32(E1000_RXDCTL(rx_ring-&gt;reg_idx), 0);<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; <o:p></o:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; synchronize_net();<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;@@ -47,24 +54,27 @@ static void igb_txrx_ring_di=
sable(struct igb_adapter *adapter, u16 qid)<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; /* Rx/Tx share the same napi context. */<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; napi_disable(&amp;rx_ring-&gt;q_vector-&gt;napi);<o:p></o:p><=
/p>
<p class=3D"MsoNormal">&gt; <o:p></o:p></p>
<p class=3D"MsoNormal">&gt;-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; igb_clean_tx_ring(tx_ring);<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; if (tx_ring) {<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; igb_clean_tx_ring(tx_ring);<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; memset(&amp;tx_ring-&gt;tx_stats, 0, sizeof(tx_ring-=
&gt;tx_stats));<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; }<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; igb_clean_rx_ring(rx_ring);<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;-<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; memset(&amp;rx_ring-&gt;rx_stats, 0, sizeof(rx_ring-&gt;rx_st=
ats));<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; memset(&amp;tx_ring-&gt;tx_stats, 0, sizeof(tx_ring-&gt;tx_st=
ats));<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; }<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; <o:p></o:p></p>
<p class=3D"MsoNormal">&gt; static void igb_txrx_ring_enable(struct igb_ada=
pter *adapter, u16 qid)<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; {<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; struct igb_ring *tx_ring =3D adapter-&gt;tx_ring[qid];<o:p></=
o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; struct igb_ring *tx_ring =3D igb_xsk_tx_ring(adapter, qid);<o:p></o=
:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; struct igb_ring *rx_ring =3D adapter-&gt;rx_ring[qid];<o:p></=
o:p></p>
<p class=3D"MsoNormal">&gt; <o:p></o:p></p>
<p class=3D"MsoNormal">&gt;-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; igb_configure_tx_ring(adapter, tx_ring);<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; if (tx_ring)<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; igb_configure_tx_ring(adapter, tx_ring);<o:p></o:p><=
/p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; igb_configure_rx_ring(adapter, rx_ring);<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; <o:p></o:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; synchronize_net();<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; <o:p></o:p></p>
<p class=3D"MsoNormal">&gt;-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; clear_bit(IGB_RING_FLAG_TX_DISABLED, &amp;tx_ring-&gt;flags);=
<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; if (tx_ring)<o:p></o:p></p>
<p class=3D"MsoNormal">&gt;+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp; clear_bit(IGB_RING_FLAG_TX_DISABLED, &amp;tx_ring-&g=
t;flags);<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; <o:p></o:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; /* call igb_desc_unused which always leaves<o:p></o:p></p>
<p class=3D"MsoNormal">&gt; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp; &nbsp;* at least 1 descriptor unused to make sure<o:p></o:p><=
/p>
<p class=3D"MsoNormal">&gt;-- <o:p></o:p></p>
<p class=3D"MsoNormal">&gt;2.56.1<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Reviewed-by: Jedrzej Jagielski <a href=3D"mailto:jed=
rzej.jagielski@intel.com">
jedrzej.jagielski@intel.com</a><o:p></o:p></p>
</div>
</body>
</html>

--_000_PH0PR11MB590273EC3E623D160E504757F05E2PH0PR11MB5902namp_--
