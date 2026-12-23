Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7F4606A336
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 10:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MvyUcThN;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmMTSSb4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EEB5E40B05;
	Wed, 23 Dec 2026 10:06:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uON3X5UfCwnY; Wed, 23 Dec 2026 10:06:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2921D40B08
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798020368;
	b=tHsexV6UDL2g+chOs0jChcBfbUdz25By6g30VTnpx+6R7I55et5XKWTYsrwbrw+0pL3L
	 L49NoIB81jQt8EO0Mv9/fVOmFMsJ7J7NWpkVzd/cXdMaPeq8oqhEiDHW7R93X1kbWzKwe
	 +l4k1HEpSW0K81W98agpIUqlj/k+VmksQHyb1Q0SuV8EzaD2TYc2x95HXj9Hg0rjrClkj
	 asoejBtUcG2yidKfa8wavisHFhsiz/UukK5qQte3dUSD07NyIHQPiB33OZ+8QqNN5QAh+
	 5YLXzwWSsqgtfLSVUZBE378TY4UWC7bnjiw9OTTAeKgRvOCu2RISxVvYKeuoHfvCNrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798020368;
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
	bh=L3S3fZgv/Px3ySZ621o3wiMUxenka8hbRBxv7IBOh9c=;
	b=dMR1HLStx3ztJgk0mTUr3iILzZVjaxTvhoR7dLR7cZgVQ1m/S4mHpNBJ7bJPpe1Muj2H
	 aK7jPPtClt7jG3RONEbmhmbc/EWQy06C0aHL6RyaElrCJaM8NSFzX8hSqVtjjy9bbibza
	 Y4s7vsRdIW04MVrKCEGNeJGvKOZmrhhvy+K+d/meMtIpMxrtxwZJA581ZYljx107jo9Bj
	 Ik32qK+2TJVwC6fa3jAKSiunOJT4lWiRrovKDZeRnnBYWvtbiD8dCo1wCirJrGqHevX9e
	 11bwzXDGCl9hz78U2EfLGBSVthOaWaZQa4pAYieeBqTi+QruI816LtsfM/Neg9BSKuQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798020368;
	bh=L3S3fZgv/Px3ySZ621o3wiMUxenka8hbRBxv7IBOh9c=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MvyUcThNB9wsiAjqSSlEghHl+duTFaw8PHgDrcwUjMwUGv65qUp/ET9QvIjN53uT8
	 5BtO0AHymhkdqdJRbo7gNUwqVZBkAa0zpFwGuLKrny+1Q/BH9i1XKILELhgdFxYRzZ
	 Hul0JRO6SSLOZ0m789Z7Vmke/18VaCx0ONVgXOeeKTDybJ10yBMVRWrzF6uintlbv9
	 kxC1A1LwNmBWHoP4uYYV1GYW9EbQajYKDdiBIIkLYgTHN+rMLhBm40HvE83+v9DbMj
	 YJU4HTxmPcmBdcfq9giRu+WrGdRaMoa9eDalKduP6ugCBfWP0b6r/RSD7M1EEJdq/z
	 1IR7cDdy0hUYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2921D40B08;
	Wed, 23 Dec 2026 10:06:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8903F75
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 10:06:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6EAD280E6F
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 10:06:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vA7RCuEtSrpx for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 10:06:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3357180E67
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.19;
 helo=mgamail.intel.com; envelope-from=arkadiusz.kubalewski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=fmMTSSb4
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3357180E67
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 10:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798020365; x=1829556365;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=L3S3fZgv/Px3ySZ621o3wiMUxenka8hbRBxv7IBOh9c=;
 b=fmMTSSb4kd7O6IhOqmuA6R88XRRuB5gOBUQ0o3a0NKAekw/DdU5YzUqq
 B8hjvw0gMar82+qV7ln0ntk1ZMcSWjsgLstY+B1o2AG1UIO0cN2lFuaFl
 o0F+X8IYE8VxnTICVx9syEB+76qHkd88qQy1K7H93W+6rJvzFCSoR09Dp
 r/j2MDb069vHGrIUM9KZA9/+5kTzIfjIBIKDpLY+eaCVjH4te4qdTRGQM
 FmTp4uYBpHda4FEQT0WFn6IWtJo405bIte0Xv8HSrHuRqXj/55RC54sH0
 22J4BCo9A71XrY4JwMZomCszTVHH1u7KA1QK0YCU9/+rUisuIsTwAPbL0 g==;
X-CSE-ConnectionGUID: uGIkJqd+QXWKDE4Hmx5cWQ==
X-CSE-MsgGUID: x4SffAvtQ7WbK4z+cS3Vbw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7198909"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7198909"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:06:03 -0800
X-CSE-ConnectionGUID: OV/Kg5rwQSmWevIPt9mO4w==
X-CSE-MsgGUID: Iqy7wwaTQxSN/Ns/urxTRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19564070"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:06:03 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 02:06:02 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 02:06:02 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.38) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 02:06:02 -0800
Received: from MW4PR11MB6984.namprd11.prod.outlook.com (2603:10b6:303:22e::22)
 by SN6PR11MB179726.namprd11.prod.outlook.com (2603:10b6:805:1c::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 10:05:58 +0000
Received: from MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2]) by MW4PR11MB6984.namprd11.prod.outlook.com
 ([fe80::924e:9c6d:73ec:27f2%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 10:05:58 +0000
From: "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>
To: Alex Guo <alexguo1023@gmail.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH iwl-net] ice: dpll: keep a valid lock status if the
 initial CGU read fails
Thread-Topic: [PATCH iwl-net] ice: dpll: keep a valid lock status if the
 initial CGU read fails
Thread-Index: AQHdkrMWbnLLjieBm0GfdboLg7JMO7dqX3ng
Date: Wed, 23 Dec 2026 10:05:58 +0000
Message-ID: <MW4PR11MB69847FC1D87ABCEED12FD3339B27A@MW4PR11MB6984.namprd11.prod.outlook.com>
References: <179801254853.3139202.17831772822205131968@gmail.com>
In-Reply-To: <179801254853.3139202.17831772822205131968@gmail.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6984:EE_|SN6PR11MB179726:EE_
x-ms-office365-filtering-correlation-id: 215ecaf5-7bf7-4430-c4c9-08df60dc577e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|6133799003|38070700021|921020|22082099003|10067099003|261009223027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|11063799006|56012099006;
x-microsoft-antispam-message-info: YXw42kR6jAdcj1kL0slKXvcAh0qo2pRqRtiEtTRhqcoF/kqWHg1ZE9bKTFYvnr4H8bm+TuqnDeQ/mja+7mY8wafGVa1hYztnKzOMgsjlPhUaEtcaesI7eYRwKXJ7th6z5dy6iFMrHhTqBSxKgt+qe+SjgmadiCgLOK0v19/wR0j5RH4AawJgDIRtU4+XeIUpL6Qz4Xf7vMURHOzO4moSrN/fBM25LRZjB29AO5jrYeY3AUT4S7kbqxaSRyOApBru6oKX9c26K/uWvQHcYk364VQHkGUJ00QvXjRr4SNacDrRuwOZeqM6lmqAIbEdaxmhzaxHcBu2YQPPnEKAi9Yv9nt1HQetHOY/fPWZD8VwX6G4xfBk2yNrAVf/pGThvzX/8W6j4KHseSISvkD6nLz+mew6L7i5+5kqY1Dz5UTRCUIjE7Egzkvk9QpAZYbnCNetzsv1xGmurpgLw+3TfAt9Y1yGqyNHveL9EcOqvDDJleYXBedGeXAqtpFak1+LZsPvi3hh59RInChJGlMFV9AD/j26UPkMMteJg9mVnARZxNWuWcb1IyORfZV1BwiMGKgrz3lu7O4B9UcvaZviu5yfTOaSSSkzt5jPSHQr6+Ef8qwhuuRi30bCRK6G+GCooNmxBbhTxIiFLswAkCtf5/UxpLgZLiv8YldzosTsN1/hBJ+AjAwY5NmRGqCQ8620Z4x4pHjgT0VC3iu+z0VSL/8O8xJQ5ClJ5e8HMVHBRBslljHouoehnmlSxITq6fplEM4p
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6984.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(6133799003)(38070700021)(921020)(22082099003)(10067099003)(261009223027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?mCGM64e0D6uYSFl9pdJjv/1OgMzGfng5yM1MsYKOq+Rro+y6U3+sWCeGWIbt?=
 =?us-ascii?Q?5CYWwMchDfQwcUZ1eTH2RH+6M8dQpjUY00lW2L70A9qpJNRZQMqJpZfaoD1j?=
 =?us-ascii?Q?FR+AFUPG6H0VRM0OrjBO7qlHSI+0hpp2OOR/LHhG0Q0XnkTY1L3+4SoSXSMi?=
 =?us-ascii?Q?4gooTHuuHVb8MkOHtYnfXatKFDlBu92TLCnm7Fs2RNn/ZWD0DMhQLvcgWFN4?=
 =?us-ascii?Q?Tfqd+hUO3FjYra5XRQO8ohR3hJLU8wPVQGv71xXzzM7bkwFeSPf1TRGLh48G?=
 =?us-ascii?Q?URgj5pa7pqxemAKvG806m9rd8PmQZHdIM3DsAhVv3XC5aUe8moDEu0ppAqrZ?=
 =?us-ascii?Q?4qX0v990fWnMuK26ZQzS+6QZGL0ugYG97tz9+oI3puXYthsUrxNsJU0UiKqM?=
 =?us-ascii?Q?yCsN+2CNLUbXTpY1SwwDMF5oSgH3WfRnDMUwVsVewrqFGYECeMikwuC8kCyX?=
 =?us-ascii?Q?zzrS8xe6nOPD7kd+BdorpDvSzqyjqb/L8Kg7f0VuY66uHniJrKNOn6BHZa/3?=
 =?us-ascii?Q?BIDd53MP+dUaryPbeV58hx1XpsZY08XXUUowo5ETKFMTsGdYWLpdvcQAKlLL?=
 =?us-ascii?Q?dGEWQwGOosp8X8hM4vLVHSc5w7RO3pvaXynk7G4I9c2H3PaN6stIdrA4+fu4?=
 =?us-ascii?Q?cxaOKkprGuBYyVzqv9YIbOcVJytxsa2TRNhiOPJBHLG7s9HybqaEPZDT9mQX?=
 =?us-ascii?Q?YAulxCEVtluE/f7ebRVlcOEB1pBLriO0O2Ti4u8thE0JimkCK9DBVyIoP3h4?=
 =?us-ascii?Q?X3bjspVyI4KZb4zIyurNEsg4+rno9aC+V/7M6/BbqxH+86UEMzYoDfuX52l2?=
 =?us-ascii?Q?QrJlfIRR6cbDApu9iPL5AO/wxdXL0TndzDwPgkD8JVTa3MH8VhpebOcygB5/?=
 =?us-ascii?Q?I5av0UfF7yNHMqp24mqGqijcgqm+wqhcWFl41MwjUrNIRfjV0ziRMpH/Emjm?=
 =?us-ascii?Q?ekAi+aBtc60jVVRNxSEi+W93ZI0B9GHtTgyE7cmoCO2mHUgnfq0PYhVaWq33?=
 =?us-ascii?Q?R34WaUiDdaj3rC8R1st+lnDT6Co/nwIpKsQc2nvTPyxSSQBT536b1lt+BxR+?=
 =?us-ascii?Q?9LBMTxCUytEIdBwGSjh3D0KPj9HfWdiYp+KyeV7H/ikUGAAgQqX+GNY9Y2jS?=
 =?us-ascii?Q?MLt+1NgAxAy0iLjS+w99gY2wpgaO/ip6Jh9EKAVuKq2CH9SaK2ngzxhPDdni?=
 =?us-ascii?Q?CRkIiHz/vezOSurYU9arIFN7hz93tSp3F3pjxa87lyCMFWLnYlDf1QGvG20Z?=
 =?us-ascii?Q?qsva86wjhtxa0/820eSlBm/ckyRjndP23YTUulxOAj0HWonkYc8DtJzkIoDq?=
 =?us-ascii?Q?iaGLL47RrcPcIStcVXrkn/CLzhqOLbGvvCXrYRAxDX4kN80SMMc0CkUNIPbC?=
 =?us-ascii?Q?xyEoBE53EJ3Ig8ZqLFIUK04SaJqxWUN6CWxWIzfjiU69Sds/04oLotMacQtt?=
 =?us-ascii?Q?FxowzHQrJ0DzobrkcoYetYS1Vw94fxngXsqjhTJ5LFoq+i1MHD9WC/ssedWh?=
 =?us-ascii?Q?olPHou9+52AdR3bs8uc5NQlFQgRlyAcFeDFPMRnj4Qn8ltApYnbthtqrIG1O?=
 =?us-ascii?Q?VUz5Ya7zameZOpVd/E6IUEN2A9cw95baQkvIwOn+EjZLHIZgjAALsMFFVRf1?=
 =?us-ascii?Q?CR2H9NqyCu3oWxcl39tagfoxUw0j9zQf7TZaAJ/zbFoQxN5DsaOpQv1SuKl0?=
 =?us-ascii?Q?ZV+370QFQCYJlIcf4Wnp06unHcoTAIu5fqHEaX4gm8CXclsASGL4dcp/XDlP?=
 =?us-ascii?Q?y5dyXTy2zQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: U2D/NtvQt7Jz0rmajGY1gvanCxJx3YtILq1zHigDQbUJGGWDhKQzNFgxh6JijIT9NaaZY0hUyLUjjztYP0lsBHZW7xOsBeNyfVVUAwy7rF1gOELB37X5B6Mu4S4A8VsvtVqBE0XfwRO0hqsA9oRWtam5y8ODPmB8x7Eu64JMUGRzq+339Q8zw0Z6lJTzqOX9vFTQkknGjK7Ao2o+UHJmfCILrnwViusmy4/ndHiCCU543rJmKxaEEjjnwoXdCD1+4NAsFPq2uVCPa2Gd73OAZYzSjI6vyARVplZuI3RI4o5Q/MoPu7AuKWJaQ7qhFno7Hsz96zLKYT7au6iKg4ESYQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6984.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 215ecaf5-7bf7-4430-c4c9-08df60dc577e
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 10:05:58.5944 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: X+6YUEYJv/Lid7EaMeIAy/NAt7RlCY6DHzzsgLlU1/XZfjT+mfzbSMmIuqhy7QN+6ivvXx/f76x+oa1yJJoSO99/NSyXrxyC7pDS6XtfDlg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN6PR11MB179726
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>From: Alex Guo <alexguo1023@gmail.com>
>Sent: Wednesday, December 23, 2026 8:56 AM
>
>ice_dpll_init_dpll() reads the initial lock status of the DPLL from
>firmware with ice_dpll_update_state() before registering the dpll
>device, so that the creation notification carries a valid value. The
>return value is ignored. If the admin queue read fails,
>ice_get_cgu_state() returns without writing the status, d->dpll_state
>stays 0, which is not a value of enum dpll_lock_status, and the dpll
>core reports it in the notification and in lock_status_get() until the
>periodic worker succeeds in updating it.
>
>Set the status to DPLL_LOCK_STATUS_UNLOCKED before the read, so that a
>failed read leaves a valid value that the worker later replaces. The
>failure is already logged by ice_dpll_update_state() and registration
>is not made to fail, since the error can be transient (for example
>during reset recovery).
>
>Fixes: 7a1aba89ac54 ("ice: dpll: fix initial lock status of dpll")
>Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Thanks Alex!

The fix seems fine, although rather low prio, as cgu Admin Queue for
DPLL would fail anyway, the device would not register at all.

Reviewed-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
=20
>---
>
>    Evidence that the bug can trigger:
>    ice_dpll_init_dpll() ice_dpll.c:4577-4578: ice_dpll_update_state(pf,
>d, true) result ignored; on AQ failure ice_get_cgu_state()
>(ice_ptp_hw.c:6117) returns before writing *dpll_state, so d->dpll_state
>stays 0 (enum dpll_lock_status starts at 1, include/uapi/linux/dpll.h:42).
>dpll_device_register() then notifies and ice_dpll_lock_status_get() (860-
>873) returns 0 until the periodic worker refreshes it. Needs a failing CGU
>admin queue command at probe (rare).
>
>    Similar fixes:
>    7a1aba89ac54: the same problem (state 0 reported at registration),
>fixed for the success path only.
>
>    Not done: no reproducer; not run on hardware or with the affected
>device.
>
>    Threat model: regular bug (a wrong status value reported for a short
>time after a rare firmware error).
>
>    Build: Compile-tested with x86_64 allmodconfig:
>drivers/net/ethernet/intel/ice/ice_dpll.c.
>
>    How it was found: by an LLM-based static analysis tool that starts
>from
>    existing bug fixes and looks for other code with a similar bug
>pattern,
>    then confirmed by reading the code. It has not been reproduced at
>    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
>    hardware.
>
> drivers/net/ethernet/intel/ice/ice_dpll.c | 5 ++++-
> 1 file changed, 4 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c
>b/drivers/net/ethernet/intel/ice/ice_dpll.c
>index 5148e419f49a..58f38f5f9ff4 100644
>--- a/drivers/net/ethernet/intel/ice/ice_dpll.c
>+++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
>@@ -4573,8 +4573,11 @@ ice_dpll_init_dpll(struct ice_pf *pf, struct
>ice_dpll *d, bool cgu,
>
> 		if (type =3D=3D DPLL_TYPE_PPS &&
>ice_dpll_is_pps_phase_monitor(pf))
> 			ops =3D  &ice_dpll_pom_ops;
>-		if (cgu)
>+		if (cgu) {
>+			/* keep a valid status if the first read from FW fails
>*/
>+			d->dpll_state =3D DPLL_LOCK_STATUS_UNLOCKED;
> 			ice_dpll_update_state(pf, d, true);
>+		}
> 		ret =3D dpll_device_register(d->dpll, type, ops, d);
> 		if (ret) {
> 			dpll_device_put(d->dpll, &d->tracker);
>--
>2.43.0

