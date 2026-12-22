Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22743606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 10:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sBu9aKit;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z4U8ISD/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F00406087B;
	Tue, 22 Dec 2026 10:36:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DZAeWdoSn9CR; Tue, 22 Dec 2026 10:36:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E163B60860
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797935762;
	b=USMdiqlecPag2Id8KsZg44+OTTZY01t5POQzL5ZETBxmtFISZS4aW+5wS5GzI2Du/9Eh
	 pS7avs7GoW0nRmPWLeob9bmGzx3Cz1RjlDhkwiHoGDDBg3YryVQsPENsBzqD8YbNwGyIQ
	 KtbbBFxLikfIre9aA0SmCNOdC/uGOsADL8eNJu/iLG6Jmw1U7S/RGXcEUpDuE2LW7c2aX
	 hULOxkU/Sm1zvoxYxQc1nC5V5wq3fV+tT2HtNiX5QgeYziE5Oo0FaJGD9ib6InWYWs2UC
	 HzidNYXzmX8StdzPeOD6oJJN0ck76Lo8ZyXfa3aR7+QNPQ4TOEOyqb5wHZOj8ydiA5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797935762;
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
	bh=vGNYHAl+l8Tmo/SYXnZ5fsA5SEya59VVM+g3Mr/LBf0=;
	b=OJHjYnP19l94D0JOPvZvql+hSSMzkle4RuvkrZI0cU4QLSWCXRJkwo6zrM7T7kpiuLtq
	 +Ew2q/0823UmCjHOZtMqeOq5jR9gq7c7oSAwWPacjkmPkpTBhB9eZafdc9k6Kd9Ymydk0
	 M5Aod+DPNo+9i+Fa5Tk/X65cGYrZjauXtT8Xa+9Lodc1ZUIpJw0AfPpFWmwj08r0/BSww
	 olCNbpPopcQXGX+3ZYOnCupsya0UT4yLeceDcu+2FeNShwzW7V+ZbayfKTv5DosV4gjvI
	 xj9pxlpnhK8lXUzCVw3wU0dwQZze3SJI4ysWTVF2SW9fgbQnzxweXzMchTW2WL2nOCQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797935761;
	bh=vGNYHAl+l8Tmo/SYXnZ5fsA5SEya59VVM+g3Mr/LBf0=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sBu9aKiteqjJwng3HgBMXEK4znPCnK+2nK0fPw2p81WxcdZBIdgKDhCUyuvjhUt1z
	 jdwqQVFivsCGVV8FUXLTe7gLb/1vfG+zLT5uu5iCsExkzM4UWnn3Agr1WUDOpG2I0G
	 tt/ozUB38dVj8jIfVBa3w9+GUncgCdiK22FKEwApMp0o7ZF0lWm68QlMCYRWqxYZBD
	 mLF0yP1+XeohJxUhsSAm5NMXevBLfPcZZ1pDWh93rPZmxb6hFdx3VFe9X64q9XPNyO
	 6bv1afplzUYUn0i66Nf1s+sqIZJkvSfFvgsj4sNYE5pF8mOGgIfTTeN0Tu54GzXa26
	 bJyCLSKAdxciw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E163B60860;
	Tue, 22 Dec 2026 10:36:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 136C99DF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:36:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ED3DC80D8A
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:36:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zSO0K1vJPjIT for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 10:35:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0A37180D80
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.21
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.21;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Z4U8ISD/
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0A37180D80
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 10:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797935759; x=1829471759;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=vGNYHAl+l8Tmo/SYXnZ5fsA5SEya59VVM+g3Mr/LBf0=;
 b=Z4U8ISD/SPrGc8D1qVNxnqR17+ndpON9+yQvw1ATdmi8x8D86fz5qI0C
 m7IiTMLH8QwbGLWH+YPeXWvGHxFpr7CkaoytdEv9mVv0kiR9mu+oSckoH
 44xT/YNui8/wzrDo0CJHvbMgynx9/o8qALlaR3hG9hYsa+UX9mY/ggwrE
 1bDTRmRs8CyCr9WPp5SB39421jx0oCZp82n7Iw23pNuPbT9ttyaImupeQ
 ZfaCND6fJy0ZvsbUL4Jh3QoCgQEbZPjRQ/d3CCpk+/Ss5NMEyeB2HFjZg
 TyLhBFRxlWO9PCwzUR6FOZmqMs0crTg7bzYEmELg9LFCaZKJlcZrU9S/u A==;
X-CSE-ConnectionGUID: c41xDTLmQym6X/52FxeWIQ==
X-CSE-MsgGUID: r6VLt44cSFiztlnZYqtYmA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7175886"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7175886"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:35:58 -0800
X-CSE-ConnectionGUID: t0+8VH9PT32eWpNovgDB6Q==
X-CSE-MsgGUID: uWn7GhuzQ82M14PaGaJZ3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="16777473"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:35:57 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:35:57 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 02:35:57 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.18) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:35:55 -0800
Received: from SA1PR11MB6613.namprd11.prod.outlook.com (2603:10b6:806:254::9)
 by DS7PR11MB7885.namprd11.prod.outlook.com (2603:10b6:8:d8::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 10:35:53 +0000
Received: from SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106]) by SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 10:35:52 +0000
From: "Ilichev, Konstantin" <konstantin.ilichev@intel.com>
To: "Lobakin, Aleksander" <aleksander.lobakin@intel.com>
CC: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
Subject: RE: [PATCH iwl-net 5/5] idpf: read XDP Tx completion descriptor as
 one word on big-endian
Thread-Topic: [PATCH iwl-net 5/5] idpf: read XDP Tx completion descriptor as
 one word on big-endian
Thread-Index: AQHdj09QRKtqWbyMLE6vYn5uKRzvJLdjgouAgAI3pUCAAc3rAIABWQRg
Date: Tue, 22 Dec 2026 10:35:52 +0000
Message-ID: <SA1PR11MB6613C187DF5D0819E5FC3C6C8458A@SA1PR11MB6613.namprd11.prod.outlook.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-6-konstantin.ilichev@intel.com>
 <sashiko-outbox-278858@kernel.org>
 <SA1PR11MB66136DA5CA56144130AFF0A4845A2@SA1PR11MB6613.namprd11.prod.outlook.com>
 <7d4fe4ae-43e0-46bc-b17d-12be2cadfdf3@intel.com>
In-Reply-To: <7d4fe4ae-43e0-46bc-b17d-12be2cadfdf3@intel.com>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR11MB6613:EE_|DS7PR11MB7885:EE_
x-ms-office365-filtering-correlation-id: e97e509e-870d-432f-5742-08df60175a85
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|38070700021|22082099003|261021123027099003|10067099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261022113327099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: O6hzAssP7uzH4WeMUbEu6Lcx4AftkNBqGxnTI7S9Z7iLpL02QqG/BqGJhp8kDaL8D8MR1xdFpvuB1E38LJ5FahEbYnYsDQFumBTFkvUgfzHnVQt51uMCb47yGAvebXmbmY5BExyzlrfjXsyWtXjQQ5o2VFix1TscZBKycq2UEY61Os4R6/EwJu4XHdjPQcP1te8DlNU2kW4D51vX/7ZwtyhO2bseMo9kjgY+Nod1eq5PwCRRH70nBlKScmtesYuEMx3d9th3DZLMIncIKyJohbN7gagqk6cjTZwq/qrw8sVQ2PaFVtYGOYdRXYmRVpw8IpUO9tNaPFqgt/hk+bo88aG2BmsHYRHcixkcJkKkPyHMSLiza9F7k7uEdIin8LxMOvUvOGse5c7XY+L6r5SnqalzFm617/5oXV1LsbDWHClxe5d3oT5ojFW0cNgCmT5zizvStPFvJ9oDnlyERgCF/p34zgM8/ctYFllNkoTxUwwiEJVUK3X7gA7n4dghrknsIlPta9qYH9gyRNoVf84Ve+vbbuvqEQGxirqx5I3slGHFNbrvVNzWT7O712EZp44Uuh9J3OFqXJ/abXTLhcNoVcifP9s3d7UQ/OVzf40YwzQkBXF5U9IfFwOI0GnKfBM5U9QMbxnOivTZhzXzULLbax22TAPOl1k03A3chOF/QOd5BaYHWci5usJinZYcd845ZFMETGdPi57MtvNcZqSTwoZC6QMOebACyFcXgOUgEkA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR11MB6613.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(38070700021)(22082099003)(261021123027099003)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022113327099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TFM2SXlBUk1iYy83cUtXNk83aC95VHhyei9rOFdUelJHMzNHRTBwVnRpbDI5?=
 =?utf-8?B?NWJHRWkySXZGLzE0V25mYzBRdmQrM2tDUnZrVkJxMDVtS0xUd2QzUEEzQm5m?=
 =?utf-8?B?VUwwaUg0c05JRWJEZGtSVDMrRnI0c3l4OGhVT21WSEcwZkxXNjgxNktXaVFR?=
 =?utf-8?B?ckhtb3VBblVieElSM3laZWdBNThCcmZrOHZPQkFYZ0pXNnBaNjBySTJTU1RQ?=
 =?utf-8?B?MVovNVBORGtKbEgrRkVLUHFsV21VUGZBVXlyMUJQTDJXMWZXMWVjWkZNdmhP?=
 =?utf-8?B?aHF5MWpOMFU4dUJKZ2NxSTZiaWFzOVpxd3hGN28vOUY4eEIxak9Qdkwya0lx?=
 =?utf-8?B?UEp1SDdzVURFSDFWS3VoNTRhV0lURTlkZHpoVXAxRjBCalBWYUJlZVpWNjRn?=
 =?utf-8?B?c0EyUFBqNXhMckZqbFZzM0poUHJtRWNjZGJZRGtCckRyQ29HR2twN21oaGVm?=
 =?utf-8?B?RTg5ejVhRmFoQkR1K2huSUd0bm5ObEExZURISlFWRjd4RTFpd3pOVjRhNVFV?=
 =?utf-8?B?bExMMCtaZ09KLzdtaWZRS091OElVOUltUkNVSzRPL3FBQWEzdVlqTTduMHpa?=
 =?utf-8?B?c3MxL2FlSFlkZkQyZXp6bHJpVnVtSGtIWjY2VzgrdWVsQWx2azd6bkRONVlQ?=
 =?utf-8?B?SjRLRUowSVdDRWtBUTRSeGw3Uzh2L28zMkw5WHJzRFRrTVFkdTRDWTZ3Nzhq?=
 =?utf-8?B?Q3JhNDF1SlYvK3BxbzJLV25NSFl6bDNzdDFwU0JmbWtqWWtTUlNFMFVta0tH?=
 =?utf-8?B?Qy9Ea3NrMFNzWmE1SEd5NnVjQ3NUQUFZRTVIeUFua1JNMTRDelYzUmloZFVy?=
 =?utf-8?B?dFRXVDhwMmVORVl3WWRiSzRiVThwY25ZTFQ1MGM5ZjlXdUl6ZThIaTNzMHRm?=
 =?utf-8?B?Yisvd2ozbEtVbDFmL1BESGxxOVVjMVBZVnBoQ3UzYzlLdGFvbkRQUGRjWkk1?=
 =?utf-8?B?MnFBSzRwbms5UERZanhHRis2QnBmOFpKR0VDTUhnSVZmWU9Hbi9xWFh6ZFBI?=
 =?utf-8?B?NWtmVkpJajFoVmxJMUsvZlJHb01oQjY1L3RhZzdPRmtoNFhpbmtOTEpuRmRk?=
 =?utf-8?B?bjg5N08wREV4amNCb0xTZXEzK0cwc2d6Wmp0TGtNVmJjSXBMUFFwczYwSElX?=
 =?utf-8?B?SDRwZG9FWnhheDZhbkRJUWhoZ3dadnV3MmVzT0pEZ1JlYnl0MnBqWm12VUQ0?=
 =?utf-8?B?cVVCbTFtK2ZNUllta29QeDlQVU1POFZSQUY2NjBUMGJ1YmQ5blpPZGUwSzdw?=
 =?utf-8?B?aHJrSkszcXBQbVB0M1NQMGZ0YlJES2ZneXdXOXNaSVM2bmpUS1hHVHkvekRl?=
 =?utf-8?B?N1kwMVc0VnRvWGNsSEF6QWVXbUdzMWsrZTN6dDRaTEw1b0NVazNWbjFTVXll?=
 =?utf-8?B?ZnE3S2FDZDJJWjgzVWlNZjZ6NndvQXdpSU1nVjcrMlo4TkVvZ0JnbTAvSEJS?=
 =?utf-8?B?NWhWaUVXdE5kdzUzK09GSCtIYjRxdWJ4cEdDMU01Vkk4Q3NDempBK1NxZWZI?=
 =?utf-8?B?bXhTMU4zWDA2M0xyM3llQlJIc29kZ0JPdXduempKMWU3eEdvVzlhVjlxWkRY?=
 =?utf-8?B?RXg4a0NtNXRoZmgveU1zTzIwQVRuZ0FrNTdtVStmMStRaVpiWFRQMHZmZ3FW?=
 =?utf-8?B?VnpxQ0VPVUhuZGdsbkVKQlBoOXkrNGJlR0Z1dUxVNUZpYTB1SmltOUNNRFNn?=
 =?utf-8?B?WXI2cTRXR2VEajJQeVk3RkhCOHJ6ZWhOWkJGUGp1dFBuVC9uMTJVUk01MmRT?=
 =?utf-8?B?eEo3akM0ODdwTHd1ZnlNUVRnVkFRbGNIKzdNTzJPbkJxTHZTbzZ5dXlpN0l1?=
 =?utf-8?B?TWQ3SllFUVBlU0lpVXdFMVR5emJRM3p5UVcxR0srdU5DeEtnOHA4YXNFYjFx?=
 =?utf-8?B?aFFqbkcyNjdYOFFkUkJ2RjU4U1BHd0dKemVxdUJxQjJnR0lLc2dibjI0OGdG?=
 =?utf-8?B?T1k2ZlBiaExIemxjcmlLSUFHcSsvU1B2Ymo2d2R3N0JiWm9WdWlDa0pZTURP?=
 =?utf-8?B?ekJteHZuQ1NTMmowTGUvRGFBdTBjWElGb3BPK0drcmMrYVVGWEtOdFRKVkJz?=
 =?utf-8?B?d3Z4TjA4TUp0aWtoUThxcUl4cnJVZmljR2JjWW4yMndiUnFTRlhHbW1FNXps?=
 =?utf-8?B?TU8zOXJEYTdCQkNrUVhwY3h1dzVITUNneWpSRkxZUk1VY3pnSGZsbkJXTDIr?=
 =?utf-8?B?cjJ1V2l3UWFVRnNGTnFlWG9kSE0zTGNIUTFPWW1mWGVPakxaVlRNL3JhenM2?=
 =?utf-8?B?U3hTcElRUk9xMzRuVmdYa0xIL2VpTGVPUjJpMEJBUmFMQTVONkgzVDFlR2JV?=
 =?utf-8?B?M0NaZkEwM0pRd0MzNTNYd3ZDcWFJNlpvVXMycTU0UjR0VzlTVENudz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: DGJ7j+U0rWHT0Njjvk4aRumGMfm5/2sDcgAtXBtX6OfystUOyOtdabCxCdpBmpL9KRczSORZ/WyJDLBLx11+CvLfx4wddvcAiWcAQ8ElQeJMpBMZiC1rJ1rprbxrHVLZwo4kv5fCsAb7UNvFl8TLSLMsoH6lKOmnWwewn02Yd4Z9pquvBb5pnI0+QtRFa0qCt9TKQkIQ1CJZeNAiYfLv1pCNWFWnFfJPJpjyNKDhxJfbgPQkgQ/yxVLAeI39jz+Humrn1NCJEf+SMQpSU1+JpfXptSzJad5dTJvTrgLzGzTo4FmcxdrWPKm75U6V6+ICHdZZoqZyuD5424Xn7VUCrg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB6613.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e97e509e-870d-432f-5742-08df60175a85
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 10:35:52.8769 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zo/nbnkRr+NgPJ5oteRX15y3bud8vsbSL1MaVGPRi5vvoIhqpXDUD4XK+ol0w6oD6fY9PEhbv6ROKw5bbYYXecxbLqFeDx6V2e9guKenNs8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7885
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gPj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZp
ZXcgZm91bmQgMSBwb3RlbnRpYWwNCj4gPj4gaXNzdWUgdG8NCj4gPj4gY29uc2lkZXI6DQo+ID4+
IC0gW01lZGl1bV0gaWRwZjogbWlzc2luZyBSRUFEX09OQ0UoKSBvbiBsaXR0bGUtZW5kaWFuIHBh
dGggaW4NCj4gPj4gICBpZHBmX3hkcF9wYXJzZV9jcWUoKQ0KPiA+PiAtLQ0KPiA+Pg0KPiA+PiBj
b21taXQgOWI1ZTI0NGUwMGFmNDY1ZjY1MzQ1NjZlYjUxMzkyNWNiZjA1ZjdhMg0KPiA+PiBBdXRo
b3I6IEtvbnN0YW50aW4gSWxpY2hldiA8a29uc3RhbnRpbi5pbGljaGV2QGludGVsLmNvbT4NCj4g
Pj4NCj4gPj4gaWRwZjogcmVhZCBYRFAgVHggY29tcGxldGlvbiBkZXNjcmlwdG9yIGFzIG9uZSB3
b3JkIG9uIGJpZy1lbmRpYW4NCj4gPj4NCj4gPj4gVGhpcyBjb21taXQgY2hhbmdlcyB0aGUgYmln
LWVuZGlhbiBwYXRoIGluIGlkcGZfeGRwX3BhcnNlX2NxZSgpIHRvDQo+ID4+IHJlYWQgdGhlIDQt
IGJ5dGUgWERQIFR4IGNvbXBsZXRpb24gZGVzY3JpcHRvciB3aXRoIFJFQURfT05DRSgpIGFuZA0K
PiA+PiBsZTMyX3RvX2NwdSgpIGluc3RlYWQgb2YgdHdvIHNlcGFyYXRlIDE2LWJpdCBhY2Nlc3Nl
cy4NCj4gPj4NCj4gPj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9p
ZHBmL3hkcC5jDQo+ID4+PiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lkcGYveGRwLmMN
Cj4gPj4+IGluZGV4IGJkMzQyZGUzNWMyZTYuLmM2ZTE0N2IzOGE3MDEgMTAwNjQ0DQo+ID4+PiAt
LS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZHBmL3hkcC5jDQo+ID4+PiArKysgYi9k
cml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZHBmL3hkcC5jDQo+ID4+PiBAQCAtMjM2LDggKzIz
Niw3IEBAIHN0YXRpYyBpbnQgaWRwZl94ZHBfcGFyc2VfY3FlKGNvbnN0IHN0cnVjdA0KPiA+Pj4g
aWRwZl9zcGxpdHFfNGJfdHhfY29tcGxfZGVzYyAqZGVzYywgICNpZmRlZiBfX0xJQkVUSF9XT1JE
X0FDQ0VTUw0KPiA+Pj4gIAl2YWwgPSAqKGNvbnN0IHUzMiAqKWRlc2M7DQo+ID4+PiAgI2Vsc2UN
Cj4gPj4+IC0JdmFsID0gKCh1MzIpbGUxNl90b19jcHUoZGVzYy0+cV9oZWFkX2NvbXBsX3RhZy5x
X2hlYWQpIDw8IDE2KSB8DQo+ID4+PiAtCSAgICAgIGxlMTZfdG9fY3B1KGRlc2MtPnFpZF9jb21w
dHlwZV9nZW4pOw0KPiA+Pj4gKwl2YWwgPSBsZTMyX3RvX2NwdShSRUFEX09OQ0UoKihjb25zdCBf
X2xlMzIgKilkZXNjKSk7DQo+ID4+PiAgI2VuZGlmDQo+ID4+PiAgCWlmICghISh2YWwgJiBJRFBG
X1RYRF9DT01QTFFfR0VOX00pICE9IGdlbikNCj4gPj4+ICAJCXJldHVybiAtRU5PREFUQTsNCj4g
Pj4NCj4gPj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+ID4+IFNob3VsZCB0aGUgX19MSUJFVEhfV09S
RF9BQ0NFU1MgYnJhbmNoIGFsc28gdXNlIFJFQURfT05DRSgpIHdoZW4NCj4gPj4gcmVhZGluZyBk
ZXNjPw0KPiA+Pg0KPiA+PiBpZHBmX3hkcF9wYXJzZV9jcWUoKSByZWFkcyBjb2hlcmVudCBETUEg
Y29tcGxldGlvbiBkZXNjcmlwdG9ycyBmcm9tDQo+ID4+IGlkcGZfeGRwc3FfcG9sbCgpIHdpdGhv
dXQgYSBkbWFfcm1iKCksIGNoZWNraW5nIHRoZSBsb3dlciAxNiBiaXRzDQo+ID4+IHNlcGFyYXRl
bHkgZnJvbSB1cHBlcl8xNl9iaXRzKHZhbCkuICBXaXRob3V0IFJFQURfT05DRSgpLCB0aGUNCj4g
Pj4gY29tcGlsZXIgY2FuIHN0aWxsIHNwbGl0IG9yIHJlZmV0Y2ggdGhlIHBsYWluIDMyLWJpdCBs
b2FkIG9uIGxpdHRsZS1lbmRpYW4gYnVpbGRzLg0KPiA+Pg0KPiA+PiBUaGF0IGFsbG93cyB0aGUg
c2FtZSBtaXhlZC1nZW5lcmF0aW9uIHJhY2Ugb24gbGl0dGxlLWVuZGlhbiBzeXN0ZW1zLA0KPiA+
PiBwYWlyaW5nIGEgbmV3IGdlbmVyYXRpb24gYml0IHdpdGggYSBzdGFsZSBxX2hlYWQgYW5kIGNv
cnJ1cHRpbmcgWERQDQo+ID4+IFR4IGNvbXBsZXRpb24gY2xlYW51cC4NCj4gPj4NCj4gPj4gU2lu
Y2UgbGUzMl90b19jcHUoKSBpcyBhIG5vLW9wIG9uIGxpdHRsZS1lbmRpYW4sIGRyb3BwaW5nIHRo
ZSAjaWZkZWYNCj4gPj4gX19MSUJFVEhfV09SRF9BQ0NFU1Mgc3BsaXQgYW5kIGFsd2F5cyB1c2lu
Zw0KPiA+PiBsZTMyX3RvX2NwdShSRUFEX09OQ0UoKihjb25zdCBfX2xlMzIgKilkZXNjKSkgcHJv
dGVjdHMgYm90aA0KPiA+PiBlbmRpYW5uZXNzZXMgd2l0aCBubyBvdmVyaGVhZC4NCj4gDQo+IDEu
IENhbiBzb21lb25lIGV4cGxhaW4gbWUgd2h5IEFJIGtlZXBzIGFza2luZyBmb3IgUkVBRF9PTkNF
KCkgZm9yIGRlc2NyaXB0b3INCj4gZmllbGRzIGFuZCB3aHkgcGVvcGxlIGxpc3RlbiB0byB0aGlz
Pw0KPiBEZXNjcmlwdG9yIHdyaXRlYmFja3MgYXJlIGF0b21pYywgaWYgdGhlIGdlbmVyYXRpb24g
ZG9lc24ndCBtYXRjaCAoaXQncw0KPiAxIGJpdCwgaXQgY2FuJ3QgdGVhciEpLCB3ZSBkb24ndCB0
b3VjaCB0aGlzIGRlc2NyaXB0b3IgYXQgYWxsLg0KPiANCj4gMi4gQXJlIHlvdSBzdXJlIG9uZS13
b3JkIHJlYWQgd2l0aCBieXRlc3dhcCB3aWxsIHdvcmsgYXMgZXhwZWN0ZWQgb24gQkUNCj4gc3lz
dGVtcz8gSSBkZWxpYmVyYXRlbHkgbGltaXRlZCBfX0xJQkVUSF9XT1JEX0FDQ0VTUyB0byBMaXR0
bGUgRW5kaWFuIG9ubHkgYXMNCj4gMSkgSSBkb24ndCBoYXZlIGEgQkUgc3lzdGVtIHRvIHRlc3Q7
IDIpIExFIHN5c3RlbSBtYXRjaGVzIExFIGRlc2NyaXB0b3JzLCB3ZSBjYW4NCj4gcmVhZC93cml0
ZSBpdCBhcyB3ZSB3YW50Lg0KPiANCj4gRGlkbid0IEkgbWVudGlvbiB3aGljaCBwYXRjaCB0byB0
YWtlIGluc3RlYWQgWzBdPyBJJ20gc3VyZSBJIGRpZC4NCj4gDQo+IFswXQ0KPiBodHRwczovL2dp
dGh1Yi5jb20vYWxvYmFraW4vbGludXgvY29tbWl0LzQ1ZTA5OWZmYmQ3ZjRhMTg2ZmYwN2IxMWRl
NmI2ZjIzNQ0KPiA2ZDdhNmJiDQoNClRoYW5rcyBPbGVrLiBUaGUgaW50ZW50IG9mIG15IHZlcnNp
b24gd2FzIHRvIG9idGFpbiBib3RoIGZpZWxkcyBmcm9tIGEgc2luZ2xlIDMyLWJpdCBzbmFwc2hv
dCBhbmQgdGhlbiBjb252ZXJ0IHRoZSBsaXR0bGUtZW5kaWFuIHZhbHVlIGJlZm9yZSBleHRyYWN0
aW5nIHRoZW0uIFRoYXQgcmVsaWVzIG9uIHRoZSBkZXZpY2UgYW5kIHBsYXRmb3JtIHByb3ZpZGlu
ZyBhIGNvbnNpc3RlbnQgMzItYml0IHZhbHVlLCBhbmQgSSBoYXZlIG5vdCB0ZXN0ZWQgaXQgb24g
QkUgaGFyZHdhcmUuDQoNCkkgdW5kZXJzdGFuZCB0aGF0IHlvdSBwcmVmZXIgdGhlIGZpZWxkLWJ5
LWZpZWxkIHZlcnNpb24geW91IGxpbmtlZC4gSeKAmWxsIHVzZSB0aGF0IGluc3RlYWQuDQoNClNp
bmNlcmVseSwNCktvbnN0YW50aW4NCg0KDQo=
