Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2EA606A691
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 18:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6iz5PNrM;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PBHvs9QO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B33204043B;
	Thu, 10 Dec 2026 18:13:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5KNA-L5ZlRqk; Thu, 10 Dec 2026 18:13:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B3A8404EE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926391;
	b=B7QQhfFL0AGlcbWq+k/osa4dwClw1mG2Wf80eXMqUCXeu7sGJCAZnOpyLLSg2Rg/xP52
	 i23IBQOwXfwnElBdVsMyGjCj+VR06hT6taIbDOE6B6x6Ut6ayYdFohU7Df8xW6XS+FdpV
	 52XOJuuFCw2reC4ZwjyctKqOXfsjilf+4v/oruGdgXbXe9A0VHt2UfLpvSNcRBpQ1aWM/
	 aVBBDtwxKAdNKYfdzpaUt5jaIjk4TnPPK+tHgPvgiLTq9zZANtTfJKaQrIxE9NUU+kJjr
	 fakLnkQWmX0VHhRl0eGChx8TUtEV0Nuoxj+1Rw8QhgvK+NtpN6BEkt8gSls+RoOra2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926391;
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
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=iuEs/mLxGhbvVCzzJs7lbPnFxkCRnR7XWJ5vecYpF2k=;
	b=rkxpwzvsBxuDiG5A0NkDQh55xi2fsPkcufQvCxz2nYZ2rJmV1kNK4ECSIlrreQuX6fC0
	 eMBcmUFYnoFUgMKVGezu7Q6vBDa+DC+xSBCp357HuB21Q5wujfuIefZl1F7WURFurMPm+
	 c/KXCTeRe4b+7KXZyXD9z67r8HeRnuwq2mbEnpzsbjsuaoW6+PE+nzakBczo9Qjs4A7BX
	 RwtYnapf7Ovvh1LaKvRSXeRlvbh4pnjzU9zQlg9aOr4Nj0EK04ZvBZ6uYL52tVDJpfYAg
	 CzvrVTXqijSpJ+AuwQT1K04Ey0v5r/gEqBkcZqyYTChakwV8ur8dPtM36kbwvCm0PVA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796926391;
	bh=iuEs/mLxGhbvVCzzJs7lbPnFxkCRnR7XWJ5vecYpF2k=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6iz5PNrMK6ENcvuOj/SSOLrROittoHinDQbrI0xL1KNMv/kcvKcyNULXGhdZPwXUT
	 C2gRR2m9S4fprpoCD1mf+RY33nSCReA5HIIrggl7mxJWfWGi3ZulunmKkDeNWUtM9i
	 Dj7CRyW4vOtNjnW81eGnhZcGviuYSVDrhagybPwCGQXYgD9C46ggLTLuii30ENi49/
	 GuuCgOI3OlhLZK3UgNkLtS8TMjYeYHpKzgjbKY56MaMbt7xkFD5cZX62kfvbHej2Pr
	 zKN6d5u0DMOmL2w+7vM4RZP8216e/Hwi4RsI/rkXNJR+LuQG/xvMpJytR+9VGNBuJ0
	 NoIsrgihqX8ZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B3A8404EE;
	Thu, 10 Dec 2026 18:13:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D764676E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 18:13:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D4B86401A1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 18:13:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ic4ZR2GI_Vx4 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 18:13:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 172484018C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=arkadiusz.kubalewski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=PBHvs9QO
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 172484018C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 18:13:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796926389; x=1828462389;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=iuEs/mLxGhbvVCzzJs7lbPnFxkCRnR7XWJ5vecYpF2k=;
 b=PBHvs9QODeWw3gVWgfPlZjx0DYFMC+xqLoD2DFUdt80bZRYntogrQB5R
 Q/l89AAvExeY1+tjdGBH8kXl1RlSSpP5nCVmBC0yPXYYGm/+TsN8K3BFD
 63VbBEfJLpJp8TFB9eJA9tqmBZ3M8GwGlAWpMH4Lu3fWvLXh20fj8e/OM
 BU7jb1DQQZHX/ciI+IFVHrcV/U8UqxkwGKWtlOOrZC2Rxj/bFhFTsj48J
 BtlmIAaYkMet4y+oRKmYpkPF0HeMCbFNZCoGEm2jY5g3k5rZpLe9TZibg
 BimbMLYzNlH2xtEQvoxCzrZKO71yGC+RKvlXh5d+76kPzjUbN7ksdVmnZ w==;
X-CSE-ConnectionGUID: wNitk2uaTFiQqZh8s4tZ7A==
X-CSE-MsgGUID: jipJXOrsRQSBpZrmnNzZLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5915142"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5915142"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:13:04 -0800
X-CSE-ConnectionGUID: v+1bdMwKTyya51CTAIDJDA==
X-CSE-MsgGUID: 0D118xRYQGWTxoxoldOyeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15552241"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:13:04 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 10:13:03 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 10:13:03 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.56) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 10:12:04 -0800
Received: from SA1PR11MB6968.namprd11.prod.outlook.com (2603:10b6:806:2be::22)
 by DSVPR11MB9696.namprd11.prod.outlook.com (2603:10b6:8:352::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:11:28 +0000
Received: from SA1PR11MB6968.namprd11.prod.outlook.com
 ([fe80::ab18:2ee7:3448:d71a]) by SA1PR11MB6968.namprd11.prod.outlook.com
 ([fe80::ab18:2ee7:3448:d71a%3]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 18:11:26 +0000
From: "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>
To: "Vecera, Ivan" <ivecera@redhat.com>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>
CC: Vadim Fedorenko <vadim.fedorenko@linux.dev>, Jiri Pirko
 <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, Donald Hunter <donald.hunter@gmail.com>, "Nguyen, Anthony
 L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, Richard Cochran
 <richardcochran@gmail.com>, "linux-doc@vger.kernel.org"
 <linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, Min Li <min.li@microchip.com>, "Nitka,
 Grzegorz" <grzegorz.nitka@intel.com>, Karol Kolacinski
 <karol.kolacinski@intel.com>, Saeed Mahameed <saeedm@nvidia.com>, "Tariq
 Toukan" <tariqt@nvidia.com>, "Oros, Petr" <poros@redhat.com>
Subject: RE: [PATCH RFC net-next 00/19] dpll: single-owner pins, board wiring
 as pin links
Thread-Topic: [PATCH RFC net-next 00/19] dpll: single-owner pins, board wiring
 as pin links
Thread-Index: AQHdfeVWUBXyi0A7gkaspdUIgAd87LdLnKCggAGQNYCAB6dtYA==
Date: Thu, 10 Dec 2026 18:11:26 +0000
Message-ID: <SA1PR11MB69680E0717A4E49279E3BCFA9B542@SA1PR11MB6968.namprd11.prod.outlook.com>
References: <20261126203231.934632-1-ivecera@redhat.com>
 <MW4PR11MB6984F03386BB443ABE4CD5309B4A2@MW4PR11MB6984.namprd11.prod.outlook.com>
 <7f61b962-b2ac-4aee-b009-559c4c47deec@redhat.com>
In-Reply-To: <7f61b962-b2ac-4aee-b009-559c4c47deec@redhat.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR11MB6968:EE_|DSVPR11MB9696:EE_
x-ms-office365-filtering-correlation-id: 38d847ed-484b-435c-18c4-08df56e901e1
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|5023799004|4143699003|261022115727099003|261009223027099003|261021123027099003|261021135927099003|261021121427099003|261022105027099003|261022075727099003|6133799003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261102130727099003|261026140227099003|261026121527099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: DupAPOBfaq3aTr6h9oi3LVf4eBXPTv3Yuyjl77ED26D/LX8xt4lNP4ujDVHai0RCnAtkB26lWsLqn/jAXd+w3SewfLUd0b9FxAm9kO62tRmVc7bZ0QYKdQx5Czhqrox69SqEznlRrTD1cJej5sLccmshHwLokYeoD7NyCTWlYFt+KzR+qteHMDt1reEtDEdCBaHC/4JdoSgDE+8anr2ssN4B7LqeWYSnLpRzmG8+L4C/plh1/HRxGNnpLXIuhoDkiFrHyOQ+hp4ZDwh2bCfiZ6kUFIWDB6i4MSxK9hIKCE5EbFgjmZdZjbnF98q3BJyP4Fc2PVHJ9iJSQK/21yHKtw18qA9QEb606dy8byGdH8g3JSD6fLfZ77yfYb+g0y65CzORG0FeJPpBjlYz4Yomu2bSOvLw6bn366P5HCmfdgQ3Mlu2sgTu9+xDRXGnFlODgevVXx+u1J/vt9rQzyjqPKEnDNFC9OWcOrR/JN1PWDl02fkNtEjA1TG+r103i3UKm6dcNBxtXzwBgtPrfCtHEX6b5foHACbVjR2kx/aF2yW0s3xYckgfM6MqU0LF5mqj/UlKJVbvm7XBcjNGgdegTXnGBqCUiN4JcG6ruu+S9rKsCQRhpk+iLS/xzWqCEjBCUI6niqbjLgKllkAsJqyticWqVRxusBQFrzGfer9QgaWJBWA5jH2Cha01Z6V7P5a+kCb6uF8cVSWpIhO0KNuNeBnFx1fBiIRpGQ6OXau7AVw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR11MB6968.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(4143699003)(261022115727099003)(261009223027099003)(261021123027099003)(261021135927099003)(261021121427099003)(261022105027099003)(261022075727099003)(6133799003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261102130727099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SWV6S29lQlpEbmZlTG5rOU93SmVxLzRuU2xKZXFWZUgwWDRWOHRnaXIwNjZ1?=
 =?utf-8?B?b0FVTXBDN3FCc2F1SVloRU41MERiTmRaS3ZrT3ZqaTEyazBtam5sbFVHdXRa?=
 =?utf-8?B?ZnlTcnJPWnRZQ09DV2ZKV2FEV002RlEwcFNVTWpOYk1wUmJkWFRreExpb1RS?=
 =?utf-8?B?QlhjRi9hbGxOb3lkMFFEQU9ZS0dIS3JBU0RvM0I4ZlBDY0tmbDF5bE41WjdT?=
 =?utf-8?B?VUZ5eGtYeEk0cFgvVTdJMWdoOG1ZNDh1R2FWb0ErOUxnRWRtNFM2TnhMZWNr?=
 =?utf-8?B?OFl3NGNVSUN2MnRwRGNYdFlSb1M4bForVDdlYzJVeXlLY0tJbkNtcXhzUkQr?=
 =?utf-8?B?MDZMZ283a2tZSm94MHRTZjRLWGJPR2p4bk1Ccm5pWFRoYkxaNVFXRnMvK1Qw?=
 =?utf-8?B?cEUxTXFuWUhvSzFQRTY5cmRJVTZEUWpaQWVhS0h6b2tDZTdvbDUrSFhUSmtO?=
 =?utf-8?B?Y1UrRzVGQmcvM05mbGh2L2ZWRmt0NkZGaVJESyt4a2I3OHFDTjNHZExqMHFM?=
 =?utf-8?B?cEh3RlFUQmJsYXlyK21ORDdHNzRUR1ErM0tHUzdJejhQRlQxWXN4MXhaMnNv?=
 =?utf-8?B?NG5PWHVzVVVaOE9XbWc2QTNieERkZXQ0NFg2WVJ6T2huWG56Rmh5L3cxcjdR?=
 =?utf-8?B?Y0R3WG1NeTlFdVk0eEtXekpwRmRPM2FpYU5UVlNNUTY1REFQSzArMU5YM0tq?=
 =?utf-8?B?T2h3bTBVN2xUSVZ4WkVHWGJPUGhtbjFFZzZiTU10QUlLRWVjdy81dmpadStt?=
 =?utf-8?B?M0NLQ1FMZEJSWWYybldreExhVFI4dFZvQWJwMzdyMjZZMXdWb2trLzlrNndq?=
 =?utf-8?B?aFlOaU9HY3grWTRzaGpsZkQ3VjlOVmtiRDFCdDFDNHl2V2ZXUFkxNGlGM2tE?=
 =?utf-8?B?Q1NuSTBYRGNKUXRESmFkMTZtQnM4aHc0UXlqNS9qVDgvQ0piRjBZd2ZEd3ZG?=
 =?utf-8?B?Z2JWVHFNSHd5M2dFNU1qazhvOFBROUFmMnZQV2plZUwwV2JVNzZWc3BWOEtx?=
 =?utf-8?B?bUU5dTY1QmFGQUdkSWo2cGdubjQxaE1ySlRXSm96V3d1SWMxZDU4SjRxa21V?=
 =?utf-8?B?aGU0ckFYN0krbk1qYnYzOUVUNHlzN3lsTGRuYlJINGs0Y21KZUt4aDk0Zld4?=
 =?utf-8?B?T3A1SWxLQjNsYzEwU3lFY0FRWlI2dmNwSHBXN0hCdU9IcnBBQi80NTgyTDBK?=
 =?utf-8?B?RUtMRXowMW5QNmdna0V4UFdsUXp4eVJwem1VTThVVEYxOUkycGhsNHZGczJn?=
 =?utf-8?B?VmlaZXBoWmdUUGQrQzhmNWJKVGhGZG9qcXlSbzFxUWRnZFl3Y3dRZUZrMlRG?=
 =?utf-8?B?QmFVRTBnLzFFbGlXWGhNWjEzRld4MVYyRlQ1WmVpL2lQL2UzbUFURnhjZzFU?=
 =?utf-8?B?d1RUNm13OXFHMzZRaVdKaFcweDJjTjlFQzlESzN3b09WaWFSTitDSmdVb3ZY?=
 =?utf-8?B?SFgydXlndDVhYU1JRUt0NTlsNEFmUEszV2x4dFRDMTh0UlFPNno4WFVXbFIz?=
 =?utf-8?B?MjROV1k2TDFuZ2YxM0REWC9FWit1cTFmcnlvY1lBK1hKVlpRaVhXRXFEUmdX?=
 =?utf-8?B?UUp4ZjkwM1pIaG5ITnNiVkFVUTJ5eVh4T3RqS1JGM2pXUGtCYnplcU5oQTFI?=
 =?utf-8?B?ZE1hYmNvRkxQbkZmUm00eXMyMzdhVDVkOG41Y2srblVDdjUrTUhwUW1vWEZ5?=
 =?utf-8?B?R1c0R1ZvYytpQVIycWxMN2VTQ3R5UWJqNUJjQk1kRjRpblFSZjlHNTk0L0RG?=
 =?utf-8?B?RDZPaWJhOThEVVRncWpkT051ekU3N0ZJNXUraElEcmI3NHk2Nk80YVlFb1pu?=
 =?utf-8?B?SkVTMTJVcExkSUdGQ3ViU3pXT3BiRExSU0Z3MDM1M1JxZldIc0M2d3ZzN1hV?=
 =?utf-8?B?WDUrQlBkYWgwTDR2c3VmdmxrbmYwSDczbDJKR29RK3ljUCtSWFF4U1ExNExm?=
 =?utf-8?B?MkZCeUpDMklwMzJwY1pNTUlPSER2SUNYcXp6ZE4vUllScU94bmpLR09SQ3lF?=
 =?utf-8?B?NkxPUzM5Z0krYnArWUZERDFXcVNVU3FVTEpUb05DMmp0TE91YW0xdnZwaFdU?=
 =?utf-8?B?WHowYkpockl1ZW13Wlp2cHpaMlFacG9OWGI3ZS9JTWRsVmx3SE13cCtaeDZa?=
 =?utf-8?B?TGtCZUltbHBxTlU5YWw1Qm1DOHYyQ3MwWTN3SHk1NXZvQzR5ODJnYkptMmp2?=
 =?utf-8?B?NHFCaVR1bFAyem5OelJ4SW1RTVkrTnVuWTRCUkU0c2QrdlJpblZTYzc0YmNk?=
 =?utf-8?B?UkVDWHVqU0Z1a24zQ0NwRzMyWHJSZWk3ZlRvZWxobmE5cE9KUTZFQU5sMklh?=
 =?utf-8?B?SXRkem5nbGN3aktuQkJ2cHRxajZPOXVpTklxMjFLd2R4ZjZPM1pkc2g3ZzVn?=
 =?utf-8?Q?L/B6BiS69qYB2LCA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YA1thAbvnHoHp8/OKX0HbiPC+oulil5nHj6blR2si0PFBb6dX+SkWClhknMU+c5hVUI4DCHs1yt6IP4BMFWrBEfcTHCtWOv6BCvJJMPrCUyLiks3bfCtC+HXCLx2i69++6/KMsqpHPoULCmlWQ6GwewZxvQLGuqkqAMBXA5Vx+ivhlbl3MQh/in5xNCegGfrAggJ5VEhIgpcFBdHTnBCyQmXO6muh2c2g9HpqrSBB823os1Hu5U2o6/wWk6MmdTMWbNZhE1c1LDc0jJ1Sp5A8mx2lb8QOSBzEHymlFMNCN8yuHwGpNqs3nqHQ4xN7SJqRGgrBbKx6NizMZGQypnD1Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB6968.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38d847ed-484b-435c-18c4-08df56e901e1
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 18:11:26.8460 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tRaMPcHANGELz2h90ibN7IPf00u6rMrBLG4Z57nWOqg2BoizEVme95gEhoKqkCYuWT13pu4dLCxO0oE1abyZtcg2wa/7Fpa7GrNJMtVJhwk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9696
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PkZyb206IEl2YW4gVmVjZXJhIDxpdmVjZXJhQHJlZGhhdC5jb20+DQo+U2VudDogRnJpZGF5LCBE
ZWNlbWJlciA0LCAyMDI2IDY6MjQgUE0NCj4NCj5PbiAxMi80LzI2IDEzOjAwLCBLdWJhbGV3c2tp
LCBBcmthZGl1c3ogd3JvdGU6DQo+PiBbLi4uXQ0KPj4NCj4+IEhpIEl2YW4sIExvb2tzIGdvb2Qg
YXQgbGVhc3QgaW4gdGhlb3J5IDopDQo+DQo+VGhhbmtzIGZvciBsb29raW5nIGF0IGl0Lg0KPg0K
Pj4+IEZvciBhIGRyaXZlcg0KPj4+IFRYIHJlZmVyZW5jZSBhbmQgcmVjb3ZlcmVkIGNsb2NrLCBi
ZWZvcmUgYW5kIGFmdGVyICh0aGUgZmlyc3QgUEYgb2YgdGhlDQo+Pj4gYWRhcHRlciBjcmVhdGVz
IHRoZSBtdXhlcyk6DQo+Pj4NCj4+DQo+PiBUaGlzIGlzIHdoZXJlIGZpcnN0IGNvbmZ1c2lvbiBj
b21lcywgSSBkb24ndCBnZXQgdGhlIGV4YW1wbGVzLCB5b3UNCj4+IE1lbnRpb24gJ2JlZm9yZSBh
bmQgYWZ0ZXInLCBkb24ndCBzZWUgdGhpcyBoZXJlLCBwcm9iYWJseSBuZWVkcyBhIGZpeA0KPj4g
b24gYSBwcm9wZXIgc3VibWlzc2lvbi4NCj4NCj5SaWdodCwgdGhlIGxhYmVscyBnb3QgbG9zdC4g
VGhlIGZpcnN0IGJsb2NrIGlzIHRoZSBpY2UgY29kZSB0b2RheSwgdGhlDQo+c2Vjb25kIG9uZSBp
cyB0aGUgY29kZSBhZnRlciB0aGUgc2VyaWVzLiBJJ2xsIG1hcmsgdGhlbS4NCj4NCj4+PiAgIHBp
biA9IGZ3bm9kZV9kcGxsX3Bpbl9maW5kKGZ3bm9kZSwgJnRyYWNrZXIpOyAvKiBvciB3YWl0IGZv
ciBpdCAqLw0KPj4+ICAgZHBsbF9waW5fcmVnaXN0ZXIodHhjX2RwbGwsIHBpbiwgJnR4Y2xrX29w
cywgcHJpdik7DQo+Pj4gICBkcGxsX3Bpbl9vbl9waW5fcmVnaXN0ZXIoemxfaW5wdXQsIHJjbGtf
cGluLCAmcmNsa19vcHMsIHByaXYpOw0KPj4+DQo+Pj4gICBwaW4gPSBkcGxsX3Bpbl9nZXQodHhj
X2Nsb2NrX2lkLCBpZHgsIFRISVNfTU9EVUxFLCAmcHJvcCwgJnRyYWNrZXIpOw0KPj4+ICAgZHBs
bF9waW5fbGlua19hZGQocGluLCBmd25vZGUpOw0KPj4+ICAgZHBsbF9waW5fcmVnaXN0ZXIodHhj
X2RwbGwsIHBpbiwgJnR4Y2xrX29wcywgcHJpdik7DQo+Pj4gICBkcGxsX2RldmljZV9yZWdpc3Rl
cihtdXgsIERQTExfVFlQRV9HRU5FUklDLCAmbXV4X29wcywgYWRhcHRlcl9tdXgpOw0KPj4+ICAg
ZHBsbF9waW5fbGlua19hZGQobXV4X291dCwgcmNsa19md25vZGUpOw0KPj4+ICAgZHBsbF9waW5f
cmVnaXN0ZXIobXV4LCBtdXhfb3V0LCAmb3V0X29wcywgYWRhcHRlcl9tdXgpOw0KPj4+ICAgZHBs
bF9waW5fcmVnaXN0ZXIobXV4LCByY2xrX3BpbiwgJnJjbGtfb3BzLCBwcml2KTsNCj4+Pg0KPj4N
Cj4+IFdoeSBtdXggaXMgYSBkZXZpY2UgaWYgd2UgYWxyZWFkeSBoYXZlIG11eCB0eXBlIHBpbnM/
DQo+PiBXaXRob3V0IGEgZHBsbC1kZXZpY2UgdGhlIHBpbnMgYXJlIG5vdCB2aXNpYmxlPyBJdCBp
cyB0aGUgb25seSByZWFzb24/DQo+DQo+SXQgaXMgdGhlIG1haW4gb25lLiBBIHBpbiBpcyBzaG93
biBvbmx5IHdoaWxlIGl0IGlzIHJlZ2lzdGVyZWQgd2l0aCBhDQo+RFBMTCwgb3IgdW5kZXIgYSBw
YXJlbnQgcGluIHRoYXQgaXMsIGFuZCBpdHMgc3RhdGUgYWx3YXlzIGJlbG9uZ3MgdG8NCj5zdWNo
IGEgcGFyZW50OiBzZXR0aW5nIHRoZSBzdGF0ZSBvbiBhIHBhcmVudCBwaW4gY2FsbHMgdGhlIGRy
aXZlciBvbmNlDQo+Zm9yIGVhY2ggRFBMTCBvZiB0aGF0IHBhcmVudC4gVW5kZXIgSTEgdGhlIERQ
TEwgaGFzIHRvIGJlIG9uZSBvZiBpY2UsDQo+YW5kIGljZSBoYXMgbm9uZSB0aGF0IHRoZSBDR1Ug
bXV4IGZlZWRzLiBJIGxvb2tlZCBhdCByZWdpc3RlcmluZyB0aGUNCj5tdXggd2l0aCBUWEMsIGJ1
dCBUWEMgaXMgcGVyIFBGIGFuZCBzZWxlY3RzIHRoZSBUWCByZWZlcmVuY2UsIHNvIHRoZQ0KPnJl
Y292ZXJlZCBjbG9jayB3b3VsZCBzaG93IHVwIGFzIGEgVFhDIGlucHV0LCB3aGljaCBpdCBpcyBu
b3QuDQo+DQoNCkdldHRpbmcgbG9zdC4gVGhlIHBlciBQRiB0eGMgZHBsbCBkZXZpY2UgaXMgYWxy
ZWFkeSB0aGVyZSwgaXQgZ290DQpyZWdpc3RlcmVkIG91dHB1dCBwaW4gZnJvbSB6bCBkcml2ZXIg
KHNoYXJlZCB3aXRoIGZ3bm9kZSksIG5ldw0KYXBwcm9hY2ggbmVlZHMgdG8gY3JlYXRlIGFkZGl0
aW9uYWwgc3luY2UgcGluIHdpdGhpbiBpY2UgZHJpdmVyIGFuZA0Kb25seSBsaW5rIHRvIHRoZSB6
bCBjaGlwIHBpbiwgY29ycmVjdD8NCg0KQW5kIHN0aWxsIG5lZWQgdG8gd2FpdCBmb3IgcGVlciB0
byBhcHBlYXIgYmVmb3JlIHRoZSBsaW5rIGlzIGNyZWF0ZWQsDQp0aGF0IGNvbXBsZXhpdHkgc3Rp
bGwgaW4gdGhlIGRyaXZlci4gTmVlZCB0byBwZXJmb3JtIGFzeW5jIGxpbmsNCmNyZWF0aW9uIGFu
ZCBkbyBub3Qgc3RvcCBpbml0IGZvciBzdWNoIGNhc2VzLg0KDQpUaGUgb3RoZXIgY2FzZSB3aGVy
ZSByY2xrIHBpbiBpcyBtdXhlZCB0byB0aGUgemwgaW5wdXQgLSBhcyBwb2ludGVkDQpvbmx5IHJl
Z2lzdGVyZWQgcGluIGlzIHNob3duIHRvIHRoZSB1c2VyLCBidXQgYXMgd2Ugd2FudCB0byBpbnRy
b2R1Y2UNCnRoZSBsaW5rZWQtcGlucywgbWF5YmUgdGhpcyBzaG91bGQgYmUgYWxsb3dlZD8gU3Vj
aCBsaW5rZWQgcGluIHdvdWxkDQpiZSB2aXNpYmxlIC0gYXMgbG9uZyBhcyB0aGUgb3RoZXIgaXMg
cmVnaXN0ZXJlZCB3aXRoIGEgZGV2aWNlIC0+IA0KbWF5YmUgaW5jcmVhc2VkIGNvbXBsZXhpdHkg
b24gZHBsbCBzdWJzeXN0ZW0gcGFydCBidXQgZHJpdmVycy91c2Vycw0Kd291bGRu4oCZdCBoYXZl
IHRvIGRlYWwgd2l0aCBleHRyYSBkcGxsIGRldmljZXMgYW5kIHRoZWlyIGhhbmRsaW5nLCANCndo
ZXJlIGJlaW5nIHByb3ZpZGVkIHNpbmdsZSBkZXRlcm1pbmlzdGljIGFwcHJvYWNoIG9uIGFsbCBz
dWNoIGNhc2VzDQpmdXJ0aGVyLg0KDQo+Pj4gRm9yIHVzZXIgc3BhY2UgKGlkcyBmcm9tIHRoZSBH
TlItRCBiZWxvdykNCj4+PiBUaGUgemwzMDczeCBvdXRwdXQgT1VUMyAoaWQgMzYpIG5vIGxvbmdl
ciBsaXN0cyB0aGUgaWNlIFRYQyBEUExMcyBhcw0KPj4+IHBhcmVudHM7IGl0IGlzIGxpbmtlZCB3
aXRoIHRoZSBFWFRfU1lOQ0UgcGlucyBvZiB0aGUgZWlnaHQgUEZzLCB3aGljaA0KPj4+IGFyZSBp
bnB1dHMgb2YgdGhlaXIgVFhDIERQTExzOg0KPj4+DQo+Pj4gICB7J2lkJzogMzYsICdtb2R1bGUt
bmFtZSc6ICd6bDMwNzN4JywgJ3BhY2thZ2UtbGFiZWwnOiAnT1VUMycsDQo+Pj4gICAgJ3BhcmVu
dC1kZXZpY2UnOiBbeydwYXJlbnQtaWQnOiAxMSwgJ2RpcmVjdGlvbic6ICdvdXRwdXQnLCAuLi59
XSwNCj4+PiAgICAnbGluayc6IFt7J2lkJzogNH0sIHsnaWQnOiA4fSwgLi4uLCB7J2lkJzogMjZ9
XX0NCj4+DQo+PiBBIGF0dHJpYnV0ZSBuYW1lICdsaW5rJyBzZWVtcyBhIGJpdCBjb25mdXNpbmcg
YXMgaWQgaXMgdXNlZCBmb3IgYm90aA0KPj4gZHBsbHMgYW5kIHBpbnMsIHdlIGNvdWxkIG1ha2Ug
c3VyZSB0aGF0IGxpbmsgcmVmZXJzIGV4cGxpY2l0bHkgb25seQ0KPj4gdG8gcGlucyBhbmQgbWVh
bnMgb25seSB0aGF0IHdpdGhpbiBkb2NzLg0KPg0KPkFncmVlZC4gSSdsbCByZW5hbWUgaXQgdG8g
J2xpbmtlZC1waW4nLCBsaWtlICdwYXJlbnQtcGluJywgc28gdGhlIG5hbWUNCj5zYXlzIHdoYXQg
dGhlIG5lc3RlZCBpZCBpcywgYW5kIHRoZSBkb2NzIHdpbGwgc2F5IGl0IGlzIGEgcGluIGlkLg0K
Pg0KDQpHb29kIGlkZWEuDQoNCj4+PiAgIHsnaWQnOiA0LCAnbW9kdWxlLW5hbWUnOiAnaWNlJywg
J2JvYXJkLWxhYmVsJzogJ0VYVF9TWU5DRScsDQo+Pj4gICAgJ3BhcmVudC1kZXZpY2UnOiBbeydw
YXJlbnQtaWQnOiAxLCAnZGlyZWN0aW9uJzogJ2lucHV0JywgLi4ufV0sDQo+Pj4gICAgJ2xpbmsn
OiBbeydpZCc6IDM2fV19DQo+Pg0KPj4+DQo+Pj4gVGhlIHBvcnQgcGluIG9mIGVubzFucDAgKGlk
IDIpIGhhZCB0aGUgemwzMDczeCBpbnB1dHMgYXMgcGFyZW50IHBpbnMuDQo+Pj4gSXQgaXMgbm93
IGFuIGlucHV0IG9mIHRoZSBtdXhlcyAyIGFuZCAzLCBhbmQgUkNMSzAgKGlkIDApIGlzIGxpbmtl
ZA0KPj4+IHdpdGggUkVGMVAgKGlkIDI5KToNCj4+Pg0KPj4+ICAgeydpZCc6IDIsICdtb2R1bGUt
bmFtZSc6ICdpY2UnLCAndHlwZSc6ICdzeW5jZS1ldGgtcG9ydCcsDQo+Pj4gICAgJ3BhcmVudC1k
ZXZpY2UnOiBbeydwYXJlbnQtaWQnOiAyLCAnc3RhdGUnOiAnY29ubmVjdGVkJywgLi4ufSwNCj4+
PiAgICAgICAgICAgICAgICAgICAgICB7J3BhcmVudC1pZCc6IDMsICdzdGF0ZSc6ICdkaXNjb25u
ZWN0ZWQnLCAuLi59XX0NCj4+PiAgIHsnaWQnOiAwLCAnYm9hcmQtbGFiZWwnOiAnUkNMSzAnLCAn
bGluayc6IFt7J2lkJzogMjl9XSwgLi4ufQ0KPj4+DQo+Pj4gcGluLXNldCB7ImlkIjogMiwgInBh
cmVudC1kZXZpY2UiOiB7InBhcmVudC1pZCI6IDIsICJzdGF0ZSI6DQo+Pj4gImNvbm5lY3RlZCJ9
fSByb3V0ZXMgdGhlIHBvcnQgYW5kIGRpc2Nvbm5lY3RzIHRoZSBvbmUgcm91dGVkIGJlZm9yZS4N
Cj4+PiBUaGUgY2xvY2staWQgb2YgdGhlIHBvcnQgcGluIGlzIHRoZSBhZGFwdGVyIGluZGV4IGlu
c3RlYWQgb2YgdGhlIERTTi4NCj4+PiBUaGUgRTgyNSBwaW5zIGV4aXN0IHdpdGhvdXQgemwzMDcz
eCB0b28uDQo+Pj4NCj4+PiBXaGF0IGl0IHJlbW92ZXMNCj4+PiBDb3JlOiBldmVyeXRoaW5nIHVu
ZGVyIGRyaXZlciBBUEkgYWJvdmUsIGNyb3NzLW93bmVyIG9uLXBpbg0KPj4+IHJlZ2lzdHJhdGlv
bg0KPj4+IGlzIHJlamVjdGVkLiBpY2U6IHRoZSBub3RpZmllciB3b3JrLCB0aGUgZmlybXdhcmUg
bm9kZSBwYXJlbnQgcGlucyBhbmQNCj4+PiB0aGUgZm9yZWlnbiBwaW4gcmVmZXJlbmNlcy4gVGhl
IHRvbGVyYW5jZSBmb3IgYSBEUExMIHdpdGhvdXQNCj4+PiByZWdpc3RyYXRpb25zICgzM2YwMTZi
MjNhMjEpIHN0YXlzOiBvbiBFODEwIHRoZSByZWNvdmVyZWQgY2xvY2sgcGlucyBvZg0KPj4+IHRo
ZSBQRnMgd2l0aG91dCB0aGUgQ0dVIHN0YXkgcmVnaXN0ZXJlZCB3aXRoIHRoZSBEUExMcyBvZiB0
aGUgUEYgd2l0aA0KPj4+IHRoZSBDR1Ugd2hlbiB0aGF0IFBGIGdvZXMgZmlyc3QuDQo+Pj4NCj4+
PiAgIGNvcmUgKGRwbGxfY29yZSwgZHBsbF9uZXRsaW5rLCBkcGxsLmgpICArMjI0Ly0xNzMNCj4+
PiAgIGljZSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICArNzI3Ly01MDMNCj4+
PiAgIEtVbml0IHRlc3RzIGFuZCBidWlsZCAgICAgICAgICAgICAgICAgICArNTYzDQo+Pj4gICBk
b2NzLCBzcGVjLCB1YXBpICAgICAgICAgICAgICAgICAgICAgICAgKzY5DQo+Pj4gICBleHBvcnRl
ZCBzeW1ib2xzIDIxIC0+IDIwICgrMiBmb3IgS1VuaXQgb25seSksIG9wcyB1bmNoYW5nZWQNCj4+
Pg0KPj4+IGljZSBncm93cywgYXMgdGhlIFBGcyBvZiBhbiBBU0lDIHNoYXJlIHRoZSBtdXhlcyBh
bmQgdGhlIGFkYXB0ZXINCj4+PiByZWNvcmRzIHRoZSByb3V0aW5nLiBBbiBFODI1IHdpdGggTiBw
b3J0cyBoYWQgTisxIERQTEwgZGV2aWNlcyAoVFhDIHBlcg0KPj4+IHBvcnQsIFRTUExMKSBhbmQg
Mk4gaWNlIHBpbnMsIG5vdyBOKzMgZGV2aWNlcyBhbmQgM04rMyBpY2UgcGlucy4gQSBtdXgNCj4+
PiBpcyBub3QgYSBEUExMLCBidXQgdGhlIGdlbmVyaWMgdHlwZSBpcyBmb3IgZGV2aWNlcyBvdXRz
aWRlIHRoZSBFRUMgYW5kDQo+Pj4gUFBTIGNsYXNzZXMsIGFuZCB0d28gZHJpdmVyLWxvY2FsIGRl
dmljZXMgcmVwbGFjZSB0d28gY29yZSBtZWNoYW5pc21zOg0KPj4+IGNyb3NzLW93bmVyIG9uLXBp
biByZWdpc3RyYXRpb24gYW5kIGEgTVVYIHBhcmVudCBvZiBhbm90aGVyIGRyaXZlci4NCj4+Pg0K
Pj4+IExvY2tpbmcgc2VyaWVzOiB2MyBpcyBvbiBob2xkIHVudGlsIHRoZSBkaXJlY3Rpb24gaXMg
YWdyZWVkLiBPbiB0b3Agb2YNCj4+PiB0aGlzIHRoZSBydWxlIGZvciBkcml2ZXJzIGJlY29tZXMg
InlvdXIgY2FsbGJhY2tzIHJ1biB1bmRlciB5b3VyIGxvY2siLA0KPj4+IGFuZCBvcHRpb25zIEEt
RSBhcmUgbm90IG5lZWRlZC4NCj4+Pg0KPj4+IFN0YXR1czogVz0xIGJ1aWxkIGF0IGV2ZXJ5IHBh
dGNoLCBmdWxsIGJ1aWxkLCBzcGFyc2UsIGtlcm5lbC1kb2MsDQo+Pj4geW5sLXJlZ2VuLCBodG1s
ZG9jcywgS1VuaXQgKDEyIHRlc3RzLCBVTUwsIGxvY2tkZXApLiBUZXN0ZWQgb24gYSBHTlItRA0K
Pj4+IHBsYXRmb3JtIHdpdGggYSBkdWFsIE5BQyBFODI1IGFuZCBhIFpMODAxMzJCOiBsaW5rcywg
cm91dGluZyBvZiBhbGwNCj4+PiBlaWdodCBwb3J0cyB3aXRoIG5vdGlmaWNhdGlvbnMsIHRoZSBy
ZWNvdmVyZWQgY2xvY2sgYXQgdGhlIHpsMzA3M3gNCj4+PiBpbnB1dHMsIFBGIHJlc2V0LCBDT1JF
UiwgR0xPQlIsIFBGIHVuYmluZCBhbmQgYmluZCwgemwzMDczeCByZWxvYWQgYW5kDQo+Pj4gdGhl
IFRYIHJlZmVyZW5jZTsgdGhlIHRlc3Qgc2NyaXB0IGFuZCBpdHMgcmVzdWx0cyBhcmUgaW4gWzVd
LiBOb3QNCj4+PiB0ZXN0ZWQ6IEVNUFIsIGFuZCB0aGUgcmVjb3ZlcmVkIGNsb2NrIG9mIHRoZSBz
ZWNvbmQgTkFDLCB3aG9zZSBwb3J0cw0KPj4+IGhhZA0KPj4+IG5vIGxpbmsuIFByZXBhcmVkIHdp
dGggdGhlIGhlbHAgb2YgYW4gQUkgY29kaW5nIGFzc2lzdGFudC4NCj4+Pg0KPj4+IFF1ZXN0aW9u
cw0KPj4+IDEuIFRoZSBFODI1IFRYIHJlZmVyZW5jZSBhbmQgcmVjb3ZlcmVkIGNsb2NrIHZpZXdz
IGNoYW5nZS4gRmluZSwgb3INCj4+PiAgICBzaG91bGQgbmV0bGluayB0cmFuc2xhdGUgdGhlIG9s
ZCB2aWV3Pw0KPj4NCj4+IFdlIHNoYWxsIG5ldmVyIGJyZWFrIHVzZXJzcGFjZSwgcmlnaHQ/DQo+
DQo+QWdyZWVkLiBCb3RoIHZpZXdzIGFyZSBpbiByZWxlYXNlcyBhbHJlYWR5OiB0aGUgcmVjb3Zl
cmVkIGNsb2NrIHBpbnMNCj51bmRlciB0aGUgemwzMDczeCBpbnB1dHMgc2luY2UgdjcuMCAoYWQx
ZGY0ZjJkNTkxKSwgdGhlIHpsMzA3M3ggb3V0cHV0DQo+cGlucyBvbiB0aGUgVFhDIERQTExzIHNp
bmNlIHY3LjIgKDVkYjM2ZWU2Mjg0OSwgYzE5MWIzMTlmMjA4KSwgYW5kIHRoZQ0KPnRpbWUgcmVm
ZXJlbmNlIG9uIFRTUExMIGNvbWVzIHdpdGggdjcuNCAoNDFkZmMzNzg4NjdmKS4gSSdsbCBsb29r
IGF0DQo+a2VlcGluZyB0aGUgb2xkIHZpZXcgbmV4dCB0byB0aGUgbmV3IG9uZSwgdHJhbnNsYXRl
ZCBpbiBuZXRsaW5rIGZyb20NCj50aGUgbGlua3M6DQo+LSBhIHBvcnQgcGluIHdvdWxkIGFsc28g
YmUgcmVwb3J0ZWQgdW5kZXIgdGhlIHpsMzA3M3ggaW5wdXQgdGhhdCBpdHMNCj4gICBtdXggb3V0
cHV0IGlzIGxpbmtlZCB3aXRoLCBhbmQgc2V0dGluZyBpdHMgc3RhdGUgdGhlcmUgd291bGQgcm91
dGUNCj4gICB0aGUgbXV4DQo+LSBhIHpsMzA3M3ggcGluIGxpbmtlZCB3aXRoIEVYVF9TWU5DRSBv
ciBUSU1FX1JFRiB3b3VsZCBhbHNvIGJlDQo+ICAgcmVwb3J0ZWQgb24gdGhlIFRYQyBvciBUU1BM
TCBEUExMLCBhbmQgc2V0dGluZyBpdHMgc3RhdGUgdGhlcmUgd291bGQNCj4gICBzZXQgdGhlIHN0
YXRlIG9mIHRoZSBpY2UgcGluDQo+Qm90aCB3b3VsZCBydW4gb25seSBpY2UgY2FsbGJhY2tzLCBz
byB0aGUgb2JqZWN0cyB3b3VsZCBzdGF5DQo+c2luZ2xlLW93bmVyLg0KPg0KPj4+IDIuIElzIGEg
bXV4IGZpbmUgYXMgYSBnZW5lcmljIERQTEwgZGV2aWNlIHRoYXQgcmVwb3J0cyBsb2NrZWQgd2hp
bGUgaXQNCj4+PiAgICByb3V0ZXMgYSBwb3J0LCBhbmQgYXJlIE4rMyBEUExMIGRldmljZXMgZm9y
IE4gcG9ydHMgZmluZT8NCj4+DQo+PiBOb3Qgc3VyZSBpZiB0aGUgbnVtYmVyIG9mIGRwbGxzIGl0
c2VsZiBpcyBwcm9ibGVtYXRpYyBidXQgbnVtYmVyIG9mIHRoZQ0KPj4gc2FtZSB0eXBlIGNvdWxk
IGJlLCBpbiB0aGUgZW5kIHVzZXIgbmVlZHMgYSB3YXkgdG8gZGV0ZXJtaW5lIHdoaWNoIGlzDQo+
PiB3aGljaC4NCj4+DQo+PiBNdXggdHlwZSBwaW4gaXMgc3RpbGwgdGhlcmUsIHdoeSBub3QgdXNl
IGl0LCBjb3VsZCBsaW5rIHRoZSBwaW4gYW5kDQo+PiBzdWNoIGxpbmtlZCBwaW4gaXMgYXZhaWxh
YmxlIGZvciB1c2Vyc3BhY2UgYXMgbG9uZyBhcyB0aGUgbGlua2VkIGlzPw0KPg0KPlRoYXQgd291
bGQgZ2l2ZSB0aGUgbGluayBhIG1lYW5pbmcgYmV5b25kIHRoZSB3aXJlIChJNCkgYW5kIHRpZSB0
aGUNCj5pY2Ugb2JqZWN0cyB0byB6bDMwNzN4IGFnYWluOiB0aGUgbXV4IHBpbiBhbmQgdGhlIHJv
dXRpbmcgb2YgYWxsIHBvcnRzDQo+d291bGQgY29tZSBhbmQgZ28gd2l0aCB0aGUgemwzMDczeCBw
aW4uIFdpdGggdGhlIGRldmljZSwgdGhlIGljZSBwaW5zDQo+ZXhpc3Qgb24gdGhlaXIgb3duLCBh
bHNvIHdpdGhvdXQgemwzMDczeCBsb2FkZWQsIGFuZCBhIHJlcXVlc3QgYWJvdXQNCj50aGVtIHJ1
bnMgb25seSBpY2UgY2FsbGJhY2tzLg0KPg0KDQpHb29kIHBvaW50LCBidXQgSSBhbSBub3Qgc3Vy
ZSBpZiB0aGF0IG1hdHRlcnMsIGZvciB0aGUgZW5kLXVzZXIgYm90aA0KYXJlIG5lZWRlZC4gVGhl
IGljZSBwaW5zIG9uIHRoZWlyIG93biBhcmUgdXNlbGVzcyB3aXRob3V0IHRoZSB6bCBzdGF0dXMu
DQogDQo+Pj4gMy4gVGhlIHR3byBtdXhlcyBzaGFyZSBtb2R1bGUsIGNsb2NrLWlkIGFuZCB0eXBl
LCBzbyBkZXZpY2UtaWQtZ2V0DQo+Pj4gICAgZmluZHMgbmVpdGhlci4gSXMgZmluZGluZyB0aGVt
IHRocm91Z2ggdGhlaXIgb3V0cHV0IHBpbnMgZW5vdWdoPw0KPj4NCj4+IFllYWgsIHRoYXQncyBz
b21lIGlzc3VlIEkgd2FzIHRoaW5raW5nIGFkLjIsIHNlZW1zIGEgYml0IHByb2JsZW1hdGljIHRv
DQo+PiBtZS4NCj4NCj5kZXZpY2UtaWQtZ2V0IGNhbm5vdCB0ZWxsIGFwYXJ0IERQTExzIHRoYXQg
ZGlmZmVyIG9ubHkgaW4gdGhlIGluZGV4DQo+dGhlIGRyaXZlciBnaXZlcyB0aGVtLiBUaGF0IGlz
IGFscmVhZHkgc28gZm9yIGEgemwzMDczeCB3aXRoIG1vcmUNCj5jaGFubmVscyBvZiBvbmUgdHlw
ZSwgZm9yIGV4YW1wbGUgYWxsIGNoYW5uZWxzIGFyZSBQUFMgd2hlbiB0aGUNCj5maXJtd2FyZSBo
YXMgbm8gZHBsbC10eXBlcy4gVXNlciBzcGFjZSBjYW4gZmluZCBhIG11eCB0aHJvdWdoIGl0cw0K
PnBpbnM6IGZyb20gdGhlIG5ldGRldiwgaXRzIHBvcnQgcGluIGxpc3RzIGJvdGggbXV4ZXMgYXMg
cGFyZW50cywgYW5kDQo+ZnJvbSB0aGUgemwzMDczeCBzaWRlLCB0aGUgaW5wdXQgaXMgbGlua2Vk
IHdpdGggUkNMSzAgb3IgUkNMSzEsIHdob3NlDQo+cGFyZW50IGlzIHRoZSBtdXguIEZvciBhIGRp
cmVjdCBsb29rdXAsIGRldmljZS1pZC1nZXQgd291bGQgbmVlZA0KPmFub3RoZXIga2V5LCBzdWNo
IGFzIHRoZSBkZXZpY2UgaW5kZXggb3IgYSBsYWJlbC4gRG8geW91IHNlZSBhIHVzZXINCj50aGF0
IG5lZWRzIGl0LCBvciBpcyB0aGUgbG9va3VwIHRocm91Z2ggdGhlIHBpbnMgZW5vdWdoPw0KPg0K
DQpJIGRvbid0IHRoaW5rIGl0IGlzIHJpZ2h0IHRvIGRvIHNvLCBldmVuIG5vdyBmb3IgemwsIGhv
dyBkbyB0aGV5IGRpZmZlcj8NCg0KWW91IG1lYW4gJ211eCcgYXMgYSBkcGxsIGRldmljZSB3aXRo
IHRoaXMgbmV3IGFwcHJvYWNoLCByaWdodCBub3cgdGhlcmUNCmlzIG5vIHN1Y2ggaXNzdWUgb24g
aWNlIGRyaXZlci4NCg0KVGhpcyBzZWVtcyBhIGJpdCBtYWdpYywgdG8gZGV0ZXJtaW5lIGRwbGwg
ZGV2aWNlIGZyb20gcmNsayBwaW5zIGFuZA0KdGhlaXIgY29ubmVjdGlvbnMsIGlzbuKAmXQgaXQ/
DQoNCj4+PiA0LiBUaGUgZmlybXdhcmUgc3RpbGwgdHlwZXMgdGhlIHpsMzA3M3ggaW5wdXRzIGFz
IE1VWC4gTGVhdmUgaXQ/DQo+Pg0KPj4gVGhlIGlkZWEgaXMgdGhhdCBtdXggaXMgbW92ZWQgYXdh
eSBmcm9tIHpsIHJpZ2h0PyBCdXQgdGhpcyBzZWVtcyBmaW5lIGFzDQo+PiBsb25nIGFzIGl0IGxp
bmtzIHdpdGggbXV4LXR5cGUgc29tZXRoaW5nLg0KPg0KPlllcywgdGhlIG11eCBpcyBpbiB0aGUg
TklDLCBzbyBpdCBtb3ZlcyB0byBpY2UuIFRoZSB6bDMwNzN4IGlucHV0IGlzDQo+bGlua2VkIHdp
dGggUkNMSzAgb3IgUkNMSzEsIHRoZSBvdXRwdXQgcGluIG9mIHRoZSBtdXggZGV2aWNlLiBUaG9z
ZQ0KPmFyZSB0eXBlZCBFWFQsIGFzIHRoZXkgaGF2ZSBubyBjaGlsZCBwaW5zLiBJJ2xsIGxlYXZl
IHRoZSBmaXJtd2FyZQ0KPnR5cGUgYXMgaXQgaXMuDQoNClNlZW1zIGZpbmUuDQoNCj4NCj4+PiA1
LiBUaGUgaWNlIHBpbiBkb2VzIG5vdCBrbm93IHRoZSBmcmVxdWVuY3kgb24gdGhlIHdpcmUuIE9t
aXQgaXQsIGFzDQo+Pj4gICAgbm93LCBvciByZWFkIGl0IGZyb20gYSBmaXJtd2FyZSBub2RlIHBy
b3BlcnR5Pw0KPj4NCj4+IFRoaXMgY291bGQgYmUgYWxzbyBhIHByb2JsZW0gZm9yIHNvbWUgZGVz
aWducywgZnJlcXVlbmN5IG1heSBjaGFuZ2UgZHVlDQo+PiB0bw0KPj4gbGluayBzcGVlZCBjaGFu
Z2VzLCBhcyB3ZSBkZXNpZ24gdGltZS1jcml0aWNhbCBzdHVmZiB3ZSBzaGFsbCBiZSBzdXJlDQo+
PiB0aGF0DQo+PiBpdCB3b3VsZCBiZSBwb3NzaWJsZSBpbiB0aGUgZnV0dXJlIHRvIHJlYWQvd3Jp
dGUgdGhlIGZyZXF1ZW5jeSBmcm9tDQo+PiBkcml2ZXINCj4+IG92ZXIgdGhlIGxpbmtlZCBwaW4/
DQo+DQo+RWFjaCBlbmQgb2YgYSBsaW5rIHN0YXlzIGEgbm9ybWFsIHBpbiBvZiBpdHMgZHJpdmVy
LCBzbyBmcmVxdWVuY3kgb3BzDQo+Y2FuIGJlIGFkZGVkIHRvIGl0IGF0IGFueSB0aW1lLiBpY2Ug
c2V0cyB0aGUgZGl2aWRlciBvZiB0aGUgcmVjb3ZlcmVkDQo+Y2xvY2sgYnkgdGhlIGxpbmsgc3Bl
ZWQsIHNvIGlmIHRoZSBmcmVxdWVuY3kgaXMgdG8gYmUgcmVwb3J0ZWQsIGljZQ0KPmNhbiBkbyBp
dCBvbiBSQ0xLMCBhbmQgUkNMSzEsIGl0cyBvd24gcGlucywgYW5kIHVzZXIgc3BhY2UgcmVhZHMg
Ym90aA0KPmVuZHMgb2YgdGhlIGxpbmsuIFdoYXQgdGhlIHNlcmllcyBydWxlcyBvdXQgaXMgb25l
IGRyaXZlciByZWFkaW5nIG9yDQo+c2V0dGluZyB0aGUgZnJlcXVlbmN5IG9mIGEgcGluIG9mIGFu
b3RoZXIgZHJpdmVyIHRocm91Z2ggdGhlIGxpbmsuDQo+Tm90aGluZyBwYXNzZXMgdGhlIGZyZXF1
ZW5jeSBiZXR3ZWVuIHRoZSB0d28gZHJpdmVycyB0b2RheSBlaXRoZXI6DQo+dGhlIHJlY292ZXJl
ZCBjbG9jayBwaW4gb2YgaWNlIGhhcyBubyBmcmVxdWVuY3kgb3BzLCBhbmQgemwzMDczeCBkb2Vz
DQo+bm90IGxpc3RlbiB0byB0aGUgbm90aWZpZXIgY2hhaW4uDQo+VGhlIGxpbmsgaXMgYSBuZXN0
LCBzbyBhIGxpbmsgYXR0cmlidXRlIGNhbiBiZSBhZGRlZCBsYXRlciBpZiBvbmUgaXMNCj5uZWVk
ZWQgLSBvciBhIGxpbmsgYXR0cmlidXRlIHdpdGggcGF0aCBkZWxheSAoaW4gcHMpIGJldHdlZW4g
dHdvIHBpbnMNCj5jb3VsZCBiZSB1c2VmdWwgZm9yIHVzZXJzcGFjZSB0byBjb21wdXRlIHByb3Bl
ciBkZWxheSBjb21wZW5zYXRpb24uDQo+DQoNClN1cmUsIHRoYXQgbWFrZXMgc2Vuc2UuIE15IGZy
ZXF1ZW5jeSBxdWVzdGlvbiBpcyBleGFjdGx5IHJlbGF0ZWQgdG8NCnRoZSBtZW50aW9uZWQgZGl2
aWRlcnMuIEFzIHBvaW50ZWQgcmlnaHQgbm93IGljZSBkb2VzIGtlZXAgUkNMSyBvdXRwdXQNCmZy
ZXF1ZW5jeSBjb25zdGFudCwgc28gdGhlcmUgaXMgbm8gbmVlZCBvbiB1cGRhdGluZyBpbnB1dCBE
UExMDQpmcmVxdWVuY3ksIGJ1dCB0aGVyZSBhcmUgcG9zc2libGUgY2FzZXMgd2hlcmUgc3VjaCBj
b25zdGFudCBSQ0xLDQpvdXRwdXQgd29uJ3QgYmUgcG9zc2libGUgZm9yIHNvbWUgSFcgZGVzaWdu
cyAoaS5lLiBFODI1IGFuZCBsb3dlciBsaW5rDQpzcGVlZHMpIGFuZCBpbiBzdWNoIGNhc2UgaXQg
d291bGQgbWFrZSBzZW5zZSB0byBhbGxvdyBmcmVxdWVuY3kNCnJlY29uZmlndXJhdGlvbiBhbHNv
IHRocm91Z2ggdGhlIHBpbiBsaW5rcy4NCkkgYW0gbm90IHNheWluZyB3ZSBuZWVkIGl0IHRvZGF5
LCBqdXN0IHRvIGtlZXAgaW4gbWluZCB0aGlzIGZ1cnRoZXINCmV4dGVuc2liaWxpdHkuDQpBbmQg
YWdyZWUgdGhhdCBzdWNoIHBhdGggZGVsYXkgc2VlbXMgcHJldHR5IHVzZWZ1bCB0byBiZSB0aGVy
ZS4NCg0KPj4+IDYuIFNob3VsZCB0aGUgbG9ja2luZyBzZXJpZXMgYmUgcmViYXNlZCBvbiB0b3Ag
b2YgdGhpcz8NCj4+Pg0KPj4NCj4+IFRob3NlIG5lZWRzIHRvIGJlIHNlcmlhbGl6ZWQ/DQo+DQo+
WWVzLCB0aGlzIHNlcmllcyBmaXJzdC4gV2l0aCBzaW5nbGUtb3duZXIgcGlucyBhIHJlcXVlc3Qg
cnVucyB0aGUNCj5jYWxsYmFja3Mgb2Ygb25lIGRyaXZlciBvbmx5LCBzbyB0aGUgbG9ja2luZyBz
ZXJpZXMgc2hyaW5rcyB0byB0aGUNCj5tb2RlbCBmcm9tIHRoZSBvdGhlciB0aHJlYWQ6IGRwbGxf
bG9jayBwcm90ZWN0cyBvbmx5IHRoZSBvYmplY3RzIGFuZA0KPmVhY2ggZHJpdmVyIHNlcmlhbGl6
ZXMgaXRzIG93biBjYWxsYmFja3MsIGFzIFBUUCBkcml2ZXJzIGRvLiBXaXRob3V0DQo+dGhpcyBz
ZXJpZXMgaXQgbmVlZHMgb25lIG9mIHRoZSBvcHRpb25zIEEtRS4NCj4NCg0KSSB3b3VsZCB2b3Rl
IGZvciB0aGUgcmViYXNlIG9uIHRvcCBvZiB0aGlzLCBmaXhpbmcgbG9ja2luZyBpc3N1ZQ0KY291
bGQgcG9zc2libHkgZ28gdG8gbmV0LCBidXQgVEJILCB0aGlzIGFsc28gc2VlbXMga2luZCBvZiBy
ZWZhY3Rvci4NCg0KVGhhbmsgeW91IQ0KQXJrYWRpdXN6DQoNCj5UaGFua3MsDQo+SXZhbg0KDQo=
