Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B0E606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 16:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=u0mIpB3G;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EAG2xNpR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7D1E81028;
	Wed, 23 Dec 2026 16:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t4RRLpuocqHv; Wed, 23 Dec 2026 16:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF30E81022
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798041855;
	b=Y1fYBrp/J61nbC8VlSQAs4KbD5jneigkinJmBA1vrhHiFlJ9psjMGO7Vaylmf4a02jlw
	 c2pjKeGskajIoLOmTgghw7yfl0xgKZeNGoFzCU7iaf5Y0rU6VLiyj2+fk/JHQu1eUxCb+
	 ZnUgaNGg2VYtUDpbam5ppuoW2KPYeb9WvCJp7S+cFLJYcPQY6F0PE1/PzIsFPd0S6//iJ
	 KKTdTJDxg6LEt8R728OgzQiepgCwyjZk/F+/cq6WGWKGGIXRjseIH3VXTTSFJ/WTZv9VE
	 ByzXph2jEAnEsi9MI+w0KLBXxFQ8j8OPuiwqCsBxnyv0Xz0DdX4uNLoCfl1BmcLA7sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798041855;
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
	bh=WwzSAybe4CHrirYiOUiio0W+UkSlzDgILllqIBJFOk4=;
	b=jic0QeK7JNbJAZygq7mg6PK9aZyUzh9KCu8EpUF5cZ3ViVSRwfwp5fHIDe4jIzqPcmTt
	 Sj6MjuxUVQjG2GPRxlVXwtdOmfKFJeyHz+w4FycozkGwvna2BtG1m76zpAyPk2UReo678
	 rr/cN2M+Q2efSyK6BJbFJ1nW8n2lphR1SZAnQNQlR/bhKyQ9qyymTUpRj8VR92un2G7TQ
	 DuFhihFvwhY8li+syOPzxmqF/6cJ5ooEUTQe9q3eNJ0kHaI2SE32GpEiMIFygjhwWUx58
	 OIZNTtGmUphRpZv1ImpaiG7x47AleFQXxyvLIEVnjUBMirX4Wxi2ioDNtNGpqkzOgsw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798041855;
	bh=WwzSAybe4CHrirYiOUiio0W+UkSlzDgILllqIBJFOk4=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u0mIpB3Giz0oNLiOYaKpGlxJzhn8T2zJkoAhQYu0UXmVhOdylVqlIYNuc8NXQSwG4
	 cjCnSvdiDXR35RH7bfVdNIt+Dg744UbXEGYeirh6F11OhbDVlDzlJGF0S4cp0qe642
	 UfDmZkr56EVCK9ldF67hoxWCbWGLlWM2kr1w2TaiHzAv5TqPGzKOdXEMt41qIhPBWS
	 HEGZxVKBCAnkSIXzRYjoZ3wp7Dh2y+cGY0tZGcyk+14P/wbQUZyraVFn/xbGycYYxz
	 x3DlFo1pNF7lozqjQbJPsq0LXduSZNGwslqjc0KE1BD+jB0OY5bhJIryYZDdqdNHhj
	 blijApufe8foQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF30E81022;
	Wed, 23 Dec 2026 16:04:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 468832A8
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 16:04:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 381D340198
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 16:04:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SwWsl3vrJxX9 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 16:04:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CEF7F40098
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=arkadiusz.kubalewski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=EAG2xNpR
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CEF7F40098
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 16:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798041853; x=1829577853;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=WwzSAybe4CHrirYiOUiio0W+UkSlzDgILllqIBJFOk4=;
 b=EAG2xNpRivMumMiLlBIXPfYaYYpvVSajIIEbI8kik22Ll1nZvXiIz9eD
 gwfa8JU0Qm0+HUnd4lvoB1bUK9lUeIEPPsMq/QHQZHcej3pOiCwfV6fWy
 EW8J8v/U5qCKDw3l5Qvd/9ljT+iKirik04dXcfpnFJGaJekTVrbp2OEP3
 YtcX1ZNxRRTXq9wRJEITwKYzHAI4k/n2aDJAqsn6vagAfyniclPtTDGAI
 CPUZEqZHh5sm2tHmRSRm0BoJv7yfa5FxigMwETWnipRzx30KoeR/i0EUf
 DhDR4gxJT8W7cF3OjtPUrwcD6tB+/uySi97iKb7qsoidu0kMlkEBoXNh7 A==;
X-CSE-ConnectionGUID: XGBkInQlQQOfHZtghhVFuQ==
X-CSE-MsgGUID: 4Moqq7u8QGKD0S4ERzKV/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7075187"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7075187"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 08:04:10 -0800
X-CSE-ConnectionGUID: TaloNBkdQ2i15n1dc6DIyA==
X-CSE-MsgGUID: Pd0Yg6o8RUuLXdQLv/Kh4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19272271"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 08:04:10 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 08:04:07 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 08:04:07 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.57) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 08:03:55 -0800
Received: from MW4PR11MB6984.namprd11.prod.outlook.com (2603:10b6:303:22e::22)
 by DS6PR11MB704522.namprd11.prod.outlook.com (2603:10b6:8:412::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 16:03:50 +0000
Received: from MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2]) by MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 16:03:50 +0000
From: "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>
To: James Widner <jameswidner2@gmail.com>
CC: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>, 
 "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, "Lobakin, Aleksander"
 <aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Jesse
 Brandeburg" <jbrandeb@kernel.org>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>
Subject: RE: [PATCH iwl-net v2] i40e: restore DCB state when port Tx suspend
 fails
Thread-Topic: [PATCH iwl-net v2] i40e: restore DCB state when port Tx suspend
 fails
Thread-Index: AQHdkWNSQyBbbWzjoUuMA1UlfKoKvrdo4BaAgACaMoCAAVEvAA==
Date: Wed, 23 Dec 2026 16:03:50 +0000
Message-ID: <MW4PR11MB6984A227690B391733ED71BE9B27A@MW4PR11MB6984.namprd11.prod.outlook.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-2-jameswidner2@gmail.com>
 <PH0PR11MB5902FF582523042D9569E343F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
 <CANY+HFeOn9f3ihaC2PZJX8ycvBWOSU17ENH77=fM2DqNvp+0pA@mail.gmail.com>
 <MW4PR11MB698422F21178E41B23C95CEE9B58A@MW4PR11MB6984.namprd11.prod.outlook.com>
 <CANY+HFe-G726pdF-v3n-YH7cbvFDnQ9xARu3Vneen84i2i1Erg@mail.gmail.com>
In-Reply-To: <CANY+HFe-G726pdF-v3n-YH7cbvFDnQ9xARu3Vneen84i2i1Erg@mail.gmail.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6984:EE_|DS6PR11MB704522:EE_
x-ms-office365-filtering-correlation-id: 3561cfc9-b3a2-42fa-4573-08df610e5594
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|6133799003|22082099003|38070700021|18002099003|10067099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|4143699003|5023799004|56012099006|11063799006;
x-microsoft-antispam-message-info: UkJjC15Z7u2kWkG3kXs6Ey+UzN4VwAauVKkV3hfifUu7sKh9wT/x1kBnqruTPmwGi5ipm/GMuNq3yPcYpneje+9LQbYGy4Nt6+Lv1S5ygp46gDBib3OW48aUC1VxwUNSlWAd1qmw3mNedLEEE2TMyTkrdmTh4ZaO0H/04M54IB2Mc5s7dhXyo0msW/T16kQxXPZQLFQEYLcV35Q7q55yO2XN6RuOuyV54fQmT6v0P9sgsu1X6BMMZ/hdi8mtn4VQskgHM4+TZTsfhnJLgcUGfqoOrpjJq/2WQC1QKIcAN/v/RsSdvu1yy9eq4+g4NrqhWqIK0QwF6ezGiwHVubnQG5aY/JycIG+GJD5PS0Y5u2bkekZxE9hu9AOT4OPNwkinYNT6kRR/vbqRaiY0BGYeyITgMC1LeIWjHgK58Mytb4Yk9DhCIrNKDVwV7bEd0PcBhrgcX/CwlhS3mjIYOcZDgH63To5SXCmXUe9vL+B7IKRzOQYIBXkk5OkxhzaeT08oscaugach2BwisUQCE3Bnac+Ozr5bHAONNEOVUY9EzL3cXytu1jsKOe7J/zrFDTXQhysd6JqIVG7dPGN9HfGxY3DjA7ndxpMVYPFGOOpa1nAWsrE8mBLYMuti1i/b6McTFqi5VEa0v3mHFcL33iaPcQQs2pGE8FS1DevOXz6IqxYCXpX3aReNBa93+yCkZKFYJRqu9a79HPtli4J35l+kgd9K//WucvkbQEsu6vsUKQM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6984.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(6133799003)(22082099003)(38070700021)(18002099003)(10067099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(4143699003)(5023799004)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MTZTUEtPM2RGbHg5THZYSkRTTEh5aWx6MlJobjJSdUFoQ0hjN1ZJcm9JejNE?=
 =?utf-8?B?TVpMU2h0YlRCQ3ROUTVsQTNJUmMvMFA3eUtQNzNYdVY5clJrcTVVTGpWQWJh?=
 =?utf-8?B?SDl5aDU4MDF3ZnczaWFZSU9UaXVJTVJLclp6RmVEcENkM0E3T2txa25GZUhY?=
 =?utf-8?B?Y0pKQzB6S2NVSmxzZXdmbUNOa0xrVTB3RnJEZlRac0NaYis2QVQ3SVR5MTcz?=
 =?utf-8?B?amdwcVV4Yk1TSHdkeVlob3RyWnNuTjZiZHVlalduQTA5R1JwWGJGb2Nsa1Qx?=
 =?utf-8?B?T0tHWm1iTU1Qb2ZuaUF1M2pRdTkxZkU5OGFNQ0N4V0c5RVpoZUdRZDVMRWFk?=
 =?utf-8?B?WW5hZ3FzYW9Bd3E5TVZZUllHTGNWd3M1NTVvL0pOYzlPdmxzdXVxRjgzMDk5?=
 =?utf-8?B?STVWakt6TlQ5emQ0NzIzRXY1NnIyUm4yaG9VKzBZbVBJT1VwazRvOG5WS3ps?=
 =?utf-8?B?bDVRWHI5WVdxWWtCV09hdlRJR3d1TWdkSFB1L0FrTXNNMVc2MFhlYzFZZFRO?=
 =?utf-8?B?NkYvcnNBbWNUdExHVElGYmx2L3ZsWWdjTnJjczNZaU5tWFhYSyt6UkNMUHk5?=
 =?utf-8?B?S2N0T3ZabDNvVmh3ZHVVdm95NytranFCMFNmelJyY2ZEZWsyNFJZVGNPK1Mv?=
 =?utf-8?B?WjhBWHBCTnRSdE1IMldmZmRDMmk4dGhaNGxtSk9nbUJrNStoMndGZkt1V0xi?=
 =?utf-8?B?ajcybnR4RDlPRWxWM24yVmo4R1B3b3pkS1pNUVp6UzY2dkFQZzl4MjFUR1gw?=
 =?utf-8?B?Sk9hRE5waDZnMy93cUpQVnBYanVLRlFsb3lHUEI2alpRTWdPdlNBUTRlWFpI?=
 =?utf-8?B?UnhRSFJQUkd4Vk9TZ1pMWjM0cjVpZ1dVa1djQ3Fpdm4wZ3hFTWtDOGZtc0ZL?=
 =?utf-8?B?dVh2cjdzTU0zUm1nR1dzbTA0VEloQURIQUZMYnVXQyttWVZPWHJpMHEyTi9i?=
 =?utf-8?B?VjlVU3RxY01xa3hIWi96V0hBZzRTNjg4SzJvWnVjSDBoSDBCeHRjdEp5c2Ni?=
 =?utf-8?B?Qm8zbndWMGVwZEVxUWRFWDY0QlFEV09QanF1SDdLY1NURHFEMjc1Unlhb3Ir?=
 =?utf-8?B?dmRkSVJGME5XeGp4NnpQN1ZRRkd6dU5CMFdrVkdlWHNKeXBBcmRYdEdYQjF0?=
 =?utf-8?B?ajF2ckI2VlpMdVlNaFRWdW9nWEhWMFV6UWV4SExFbnNnTUlRM1BnS1QreTdq?=
 =?utf-8?B?aWxPSEJoVFZCMHhmb1pnbTJodUtBbWZvcFBZcG1QdTdQYTBCcTVtNHhiMzVl?=
 =?utf-8?B?ZjJ1S2kwbzFkM2tpT2ppOEpqZElxM3NNT2UxNk9IYnBpQUcweS8xdVA2bHpT?=
 =?utf-8?B?Z091Y2FHZWJGSUlFN2o3bkFMQ29xSXR1THM5MmwzbUlyaXBxNnF2R211UHB2?=
 =?utf-8?B?enZmQkJiZFhKVk9rak5HUjVTZjJxQWJjRHRYZC80L1cycG9tRHVHZU15WktX?=
 =?utf-8?B?ejhqTW5mSlYxM2VwTjVOWWNrUStsWGtLbUxsNnNIQXBjUjViVGo5TjhYY3Rp?=
 =?utf-8?B?eWpTSG1pVXFVUVJKcFVtU3JqQ3psT2xMYUJhWWdDNTMxdmVvN3RaV1IxelZ3?=
 =?utf-8?B?MDVXaml4RlpZR1RFdTRyN0RhY2lEbjNuS09ya0N2S25GU3VHN0h2WTFydFFI?=
 =?utf-8?B?ZjZ2RzhZTkFpMitNazk4OXViV09oVjVLU1VoanY0U3BJWDk2SWR6aGFWY1BW?=
 =?utf-8?B?V1JiUVVGOEREbmxTM1J3TTZTdms3OUtXdWlVc0FSSytIaUdvaCtlWHZVYmZk?=
 =?utf-8?B?M0h6VEZwYW1qRko3UjNVUlQwSm9mZzR4enJhOUY3Wmp1M3pRRjBJVVVxbFJi?=
 =?utf-8?B?OG5xRlk4WUtwWFJHSXEwVU9oS3BMbk9XdnpLcDF5SCtkZ2YramhKbkVhRmZ1?=
 =?utf-8?B?RmZ3YVhkeXhpeDY2YmhEaGdzK3VBTjR6elJTcUx2eU1GblFUdzdnWk9BMEhK?=
 =?utf-8?B?NU0ycUhpMmpPb2xoQ0lxb3FmbDZadWFyWDMxelFtUllta2ZUMTYxekx0NThS?=
 =?utf-8?B?YWdrUUZqWCtkSzVjaU5IWXV6OHJOVi9MWkFkbUg1dFQxZU50TVRGMTFkUm9D?=
 =?utf-8?B?dlB6NUcwanpyeGMzNndLdXAyVS9reWZoMUZGZXNGY2tZd0hzdHZJSnV4ZFE1?=
 =?utf-8?B?RG5JNm41cjgxOXpLcXFXNktCY3JwNmcxcDBQbVMzQ0g1Rlg1TGxuV0hQZVB4?=
 =?utf-8?B?Um5uOEd2OTRmU0ZUQTQxdHozY2xKWDFxQUJaQjBLRkNGdEhFVTZGKy9mZTdX?=
 =?utf-8?B?bk4wNy9LaUJoYWxFYkZjZ0VRS2QrTHEvN2U0MUVtRGEwaDRsOThWbXFsRXdN?=
 =?utf-8?B?eW1XNmtMNE5hVE5CSlh6czlSUjJPaUt3UWlWbUNuSUl6UldMSEs1dz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PPuthpfw7faOlsQKCiMnFrZMJXttMChD0hWxU3//br2BymQvmi7TM6zEHi704zGiGl+oVzkBsb+AhqWaN25Jt4vy6ktjnivZQs+L0N/O8hFpvcfJy9nDExRa4aFMgAkmbi15a+KkGrU8QOUyrZ0DDZynZtcXtRwzEVwSaMpDFEFxXbYep5eMtFtorxeCYS4HUByXJ4YdE2p8oKUF9u9tNNrk+GHp2n3P4SML3l99UBF2D5Y1jZ8qTwnWnI9u+Ofc16kwdFebeDrdYehYgXWPfmOHmntSt3ye5rUxB+RnaV5UeiVMONyguMtIbDX4MWDkRqLk3mEke1wY9j2wFvX43g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6984.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3561cfc9-b3a2-42fa-4573-08df610e5594
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 16:03:50.2750 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wk3iZk9ec8tae87KNC18k0qAwXW3HP7U9C9MOH543Su42RDaX00HJ3LIJjX20evH24r19lABzrOhvTK1qBZPXIvZkqjXgedRfj9GXozLlJc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB704522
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PkZyb206IEphbWVzIFdpZG5lciA8amFtZXN3aWRuZXIyQGdtYWlsLmNvbT4NCj5TZW50OiBUdWVz
ZGF5LCBEZWNlbWJlciAyMiwgMjAyNiA4OjU2IFBNDQo+DQo+SGkgQXJrYWRpdXN6LA0KPg0KPlRo
YW5rIHlvdSBmb3IgdGhlIGNsb3NlIHJldmlldy4gWW91ciBxdWVzdGlvbnMgc2VudCBtZSBiYWNr
IHRocm91Z2gNCj50aGUgd2hvbGUgZnVuY3Rpb24uIEkgYW0gZ2xhZCB0aGV5IGRpZC4NCj4NCj4+
IFdoaWNoIGNhc2VzIGRvIHlvdSBleHBlY3QgdGhlIHJlc3RvcmVkIHZhbHVlIHRvIHN1cnZpdmU/
DQo+DQo+VmVyeSBmZXcuIE9ubHkgd2hlbiB0aGUgcmVidWlsZCBkb2VzIG5vdCByZWFjaCB0aGF0
IGNsZWFyOg0KPg0KPiAgLSBtcXByaW8gaXMgZW5hYmxlZDsNCj4gIC0gdGhlIGNhcmQgaXMgYW4g
WDcxMC1UKkwgYXQgMi41RyBvciA1RzsNCj4gIC0gaTQwZV9kY2Jfc3dfZGVmYXVsdF9jb25maWco
KSBmYWlsczsNCj4gIC0gdGhlIHJlYnVpbGQgc3RvcHMgYmVmb3JlIGk0MGVfaW5pdF9wZl9kY2Io
KS4NCj4NCj5JbiB0aGUgbm9ybWFsIGNhc2UgdGhlIHJlc3RvcmUgZG9lcyBub3RoaW5nLiBZb3Ug
YXJlIHJpZ2h0IHRoYXQgaXQNCj53YXMgbm90IHdvcnRoIHRoZSBleHRyYSBwYXJhbWV0ZXIuDQo+
DQo+PiBBbHNvLCBkb2VzIHRoZSBmbGFnIG5lZWQgdG8gY2hhbmdlIGJlZm9yZSB0aGUgc3VzcGVu
ZCBhdCBhbGw/DQo+DQo+Tm8uIEkgbGlrZSB5b3VyIHZlcnNpb24gYmV0dGVyIHRoYW4gbWluZS4g
Tm90aGluZyBvbiB0aGlzIHBhdGggcmVhZHMNCj50aGUgZmxhZyBiZXR3ZWVuIHRoZSBvbGQgcGxh
Y2UgYW5kIHRoZSBuZXcgb25lLiBUaGUgdHJhbnNtaXQgcGF0aCBjYW4NCj5zdGlsbCByZWFkIGl0
IHVudGlsIHRoZSBWU0lzIHN0b3AuIEl0IG5vdyByZWFkcyB0aGUgb2xkIHZhbHVlIHRoZXJlLA0K
PndoaWNoIG1hdGNoZXMgdGhlIGNvbmZpZ3VyYXRpb24gaW4gdXNlLg0KPg0KPnYzIGRvZXMgaXQg
eW91ciB3YXkuIFRoZSBmbGFnIGNoYW5nZXMgYWZ0ZXIgYSBzdWNjZXNzZnVsIHN1c3BlbmQsIHRo
ZQ0KPmhlbHBlciBrZWVwcyBpdHMgb2xkIHNpZ25hdHVyZSwgYW5kIHRoZSBjYWxsZXIgY2xlYXJz
DQo+X19JNDBFX1BPUlRfU1VTUEVOREVELg0KPg0KPj4gVGhlIHNhbWUgcHJvYmxlbSBleGlzdHMg
ZnVydGhlciBkb3duIGluIGk0MGVfaHdfZGNiX2NvbmZpZygpLiBXaGF0DQo+PiBoYXBwZW5zIHRv
IEk0MEVfRkxBR19EQ0JfRU5BLCBhbmQgdG8gdGhlIHZhbHVlIHJldHVybmVkIHRvIGRjYm5sLCB3
aGVuDQo+PiAiTW9kaWZ5IFBvcnQgRVRTIiBvciAiRENCIFVwZGF0ZWQiIGZhaWxzIGFmdGVyIGEg
c3VjY2Vzc2Z1bCBzdXNwZW5kPw0KPg0KPlRoZSByZXN1bHQgb2YgdGhlIHJlc3VtZSByZXBsYWNl
cyB0aGUgZXJyb3IsIHNvIGRjYm5sIHJlcG9ydHMgc3VjY2Vzcy4NCj5UaGUgZmxhZyBrZWVwcyB0
aGUgbmV3IHZhbHVlLg0KPg0KPlRoaXMgaGFwcGVucyBvbiByZWFsIGhhcmR3YXJlLiBYNzEwLVQ0
TCwgTlZNIDkuNTMsIGxpbmsgYXQgMSBHYnBzLA0KPmZpcm13YXJlIExMRFAgZGlzYWJsZWQsIHVu
cGF0Y2hlZCBkcml2ZXI6DQo+DQo+ICAjIGRjYiBldHMgc2V0IGRldiBldGgwIHRjLXRzYSAwOmV0
cyAxOmV0cyB0Yy1idyAwOjAgMToxMDAgXA0KPiAgICAgICAgcHJpby10YyAwOjAgMTowIDI6MCAz
OjAgNDoxIDU6MSA2OjEgNzoxDQo+DQo+VGhlIGRyaXZlciBsb2dzICJNb2RpZnkgUG9ydCBFVFMg
ZmFpbGVkIi4gImRjYiBldHMgc2hvdyIgdGhlbiByZXBvcnRzDQo+dGhlIHJlamVjdGVkIGNvbmZp
Z3VyYXRpb24gYXMgdGhlIGN1cnJlbnQgb25lLiBUaGUgY29uc29sZSBsb2cgaXMNCj5hdHRhY2hl
ZCAoeDcxMC16ZXJvLXNoYXJlLXVucGF0Y2hlZC5sb2cpLg0KPg0KPk15IHByb3Bvc2VkIHNlY29u
ZCBmaXg6DQo+DQo+ICAtIFJldHVybiB0aGUgZmlyc3QgZXJyb3IgdG8gZGNibmwuDQo+ICAtIEtl
ZXAgdGhlIG9sZCBmbGFnIGFuZCB0aGUgb2xkIGNvbmZpZ3VyYXRpb24uDQo+ICAtIFNraXAgdGhl
IFNldCBMTERQIE1JQiBzdGVwIGFmdGVyIGEgZmFpbHVyZS4NCj4gIC0gUmVxdWVzdCBhIFBGIHJl
c2V0IGlmIHRoZSByZWdpc3RlcnMgd2VyZSBhbHJlYWR5IHdyaXR0ZW4sIGFzIHRoZQ0KPiAgICBv
dGhlciBmYWlsdXJlIHBhdGhzIGluIHRoaXMgZnVuY3Rpb24gZG8uDQo+DQo+V2l0aCBpdCwgdGhl
IHNhbWUgcmVxdWVzdCBvbiB0aGUgc2FtZSBjYXJkIGxlYXZlcyB0aGUgb2xkDQo+Y29uZmlndXJh
dGlvbiBpbiBwbGFjZS4NCj4NCj4NCj52MyB3aWxsIGhhdmUgYm90aDogeW91ciB2ZXJzaW9uIG9m
IHRoZSBzdXNwZW5kIGZpeCwgYW5kIHRoaXMgZml4Lg0KDQpIaSBKYW1lcywNCg0KVGhhbmtzIGZv
ciBkaWdnaW5nIHRocm91Z2ggdGhlIHdob2xlIGZ1bmN0aW9uIGFuZCBmb3IgcmVwcm9kdWNpbmcg
aXQNCm9uIHJlYWwgSFcsIHRoZSBkY2IgZXRzIGV4YW1wbGUgaXMgdmVyeSB1c2VmdWwuIEkgc2Vl
IHYzIGlzIGFscmVhZHkNCm91dCwgc28gSSdsbCBjb250aW51ZSB0aGVyZS4NCg0KVGhhbmtzLA0K
QXJrYWRpdXN6DQo=
