Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE49606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 01:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1irshjvn;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzEikoJP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A7B9740B42;
	Thu, 10 Dec 2026 01:45:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sAI4WZgybMjG; Thu, 10 Dec 2026 01:45:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 75CA440B38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796867148;
	b=kthCLWqwI90U/CSRFIuALujq+FZ4q5dxKbTbPIc8Ky9TRjZAjnivxm7S67/eL+9vVP0C
	 bWy5nRZfCn0YbEz6YGYuSYNoMELvsENBUd6JqSy/05PCRWTXD+i5oB3tujt1wqoPh+ZcY
	 tXoZtimnsFA2oRcgYfpmohe/nJBreV6w7bZOPKkQn5NOTbzxOT6OLVFRa6/Bb8l6TOOE/
	 vNmxOUgT9i4fb2loCSwodBJwoI6KJ+piesXyw5kfeFRQKV3LBXT+rweYibUAdxc2yhdBb
	 ASTzqLjl7cLhLnBUtmbjuussb7upx2paHu3cpaiyNA/I54ENhrpwxkLkbX5bW5nAu1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796867148;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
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
	bh=0VxZxnFhGo+E/2+6/gM9cKEFN64Q5ixEF2rJDIqVc7k=;
	b=tTNz3g81mJiCn1fLbtXwfXq8wO0X4E0iB7zqtD9K45PmlMOY0lkkinPoeHzymALO7w7M
	 ovLS+ben1rVh7ORbFBOU9za7Sz3CDuXy+reT6pc2ghIgAv9ymQNKX8WTHSdYdsVkDO3Bq
	 ggTkopS/mY5iCGdfZnVh/6ih6pQ414c3s9q289s7rrRDWANabQCuY0ZdCC44b8+YUiFxt
	 jvXm+paSX467PHcoFK8NKUi6SqnVBtSic3OsFBX2srsDWEp5udx51Y0HZjv3vy90onK0x
	 V0M1PiGO0L+/tmKLibOyM/cVXHEq2C2fgj7mFSeu2WU3QkLxuLuFmdKef1NPmaM3jog==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796867148;
	bh=0VxZxnFhGo+E/2+6/gM9cKEFN64Q5ixEF2rJDIqVc7k=;
	h=From:To:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1irshjvnbMhstatjTLzaEwYKGCOmOHfw/UkXcIZrTJU7QQk8+FlZMEm2mIVdzNu+w
	 4MV7ZGrY+Bx37V4nSRLOyuPIejARqjfwOVl9RsWbwpFMos6Syu4uv42/v/OpkckqSc
	 keDYlzH8Y0WJfE2pj6oLxbl+Zm/lhtBCoQc6I36AzEKjPV9SjPpVnt/DLZykZCzKgZ
	 UA8ZphKfb4jN5JaZbHA9Ll/ESWvlYBdlJcJ1CR6icVbn7Eg28L2aUl90IpfAdHviS9
	 BZ0+Q06DmXIdyepj0Y5Hy7Q0IknJRR49L5kQU3Cuqn6NFloPHWbwzKaePC+a8MPk9O
	 C7Paqc5Ec20WA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 75CA440B38;
	Thu, 10 Dec 2026 01:45:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 94FE325E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:45:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 870846178D
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:45:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id USAlM8DFEkTl for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 01:45:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F02AA6178E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=samuel.salin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=gzEikoJP
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F02AA6178E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796867146; x=1828403146;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=0VxZxnFhGo+E/2+6/gM9cKEFN64Q5ixEF2rJDIqVc7k=;
 b=gzEikoJPKPYXFa6ob/pbcYjvzXA/nXFEOkHQ0xNDbmx4GjjmVkpvLk0w
 y7u5sW3sN4Pmvxe8AQ58FdbhondE/IncRvVQ8PtYugvO9wAWxeX8CZyOj
 u5FJO3BUhvxT1ziZmOrtFxuv16zckTY1L7q9siK3jQMJnDovW/IG8y5Rv
 ywCm8CE6bxxLMvB6BWTIKtRL4/JNH5JfrokOAdDvWDFE/S7trnQ7fk6q6
 /Wplux3/zw9I3FfItTimzuM057JblvPcULbNeSdHdO9dFPgybyUBWOdGh
 qJQK4SdeXpUeC9ZPnlZ57bq3t33T5K5wTzZw8Qy3ROk/bARQv0m1AyxuV g==;
X-CSE-ConnectionGUID: hRGHQAsWRc6jBKN3DE29yw==
X-CSE-MsgGUID: WGhC3FAlTSuqocVjLjbMUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5861967"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5861967"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:45:40 -0800
X-CSE-ConnectionGUID: FpjJwN2VRwSAVXxGeFebHw==
X-CSE-MsgGUID: ui9olr/aT7qZWDS5pksz+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15459872"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:45:41 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:45:40 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 17:45:40 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.14) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:45:39 -0800
Received: from IA3PR11MB824491.namprd11.prod.outlook.com
 (2603:10b6:208:626::16) by DS0PR11MB7411.namprd11.prod.outlook.com
 (2603:10b6:8:150::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 01:45:33 +0000
Received: from IA3PR11MB824491.namprd11.prod.outlook.com
 ([fe80::c2b7:5964:96e1:8ffd]) by IA3PR11MB824491.namprd11.prod.outlook.com
 ([fe80::c2b7:5964:96e1:8ffd%7]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 01:45:33 +0000
From: "Salin, Samuel" <samuel.salin@intel.com>
To: "Korba, Przemyslaw" <przemyslaw.korba@intel.com>,
 "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
Subject: RE: [PATCH iwl-next v3 2/2] idpf: add direct Tx timestamp readout
Thread-Topic: [PATCH iwl-next v3 2/2] idpf: add direct Tx timestamp readout
Thread-Index: AQHdcqPsL261QVwXfkOiScCRyrifnLcqbJgAgAATQgCAKyppsA==
Date: Thu, 10 Dec 2026 01:45:33 +0000
Message-ID: <IA3PR11MB82449164BADB40DD5B45C0AB5D9B542@IA3PR11MB824491.namprd11.prod.outlook.com>
References: <20261112123503.234508-1-przemyslaw.korba@intel.com>
 <20261112123503.234508-5-przemyslaw.korba@intel.com>
 <sashiko-outbox-211168@kernel.org>
 <PH0PR11MB490458594EC62674CF057D4594702@PH0PR11MB4904.namprd11.prod.outlook.com>
In-Reply-To: <PH0PR11MB490458594EC62674CF057D4594702@PH0PR11MB4904.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB824491:EE_|DS0PR11MB7411:EE_
x-ms-office365-filtering-correlation-id: 3c67b1c8-0bec-48c1-29a2-08df565f47c2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: fa/e8OW3LqmhHzAgKKzD+Nm7dWgL4aNhyQx09YtHwcrbUpm2DmiJUsCVfNnd8WVJXbGNmFsCK8/u+dUrpZ/gMf1TEIB9WI53fJyB3c43iC05sjKypIGlsQ0oVrBxMlTcqUWaSWnJj74N1/HkppM4+ics9TraCgi2qFJagfN0Z+U44z0oD20XfKJxBKjj/iUGOUUnx0Dj78a5Z/PFxSmO7jYM6xdgDXLz7maF+VyyTibakmZbq7h/dou99xaaTXDgCQ3hl9JjbrRKJbdmrQVglLS69aMJgFKg/IOMwl8p6a3R6fxMpxZaqhpK5YWCRam/LD/XoqwzJiopMHXTMnb9hhxXT/uKV36nV2twUxqNnlYIk0sImmsV6mo+Pj7WpFfi10waByInZ7nBhOmmySCbBgd2gcasFVGcsuIFqobGBd9LUM4GfJoHe2P5IKom7brjjM8t/a4OS1kw5Mxia8LCz+OQu5BZXRnO46TgzaQhBFqFxGJ6nz7h47ZxK/uaXX6T+TMSkCbkL1/nt1FHHZE2V/Ro36enm+p7sBMzabKdlsEERW1soY7K2lN5aHwcquHUdw2bEvG8pDsubpHeXyxLWQAN7XDEJcOsVXyYgarkKNoyIehb1lpjUrsDstAbxRqWFiQRLksv0DFCFBn0iPxgJ8wMxSfrx50OaDc292Ljsyc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB824491.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QU54dGdrNE5IQ1VYMGNMWldUYVhkbmxDNXJnNnRQNS9YdkF1UjFkWkRMODhN?=
 =?utf-8?B?djZYbEwybXFxN2RTV2Q4dDl4OHV3SDNickFGWWF2bi9qOWN4M2JSNEgveU9B?=
 =?utf-8?B?VnA4ZW85S0ZWSzI2TDRQMmhpZjNYbGRRSE5PNCsrOFhJbmlqT1g2YkZRNWxV?=
 =?utf-8?B?Y3V5cHdvYUowOFN6d1U0bk0rajRVSkFHZ0NySHE5TE1HbzRURlpYYThDQVNj?=
 =?utf-8?B?bzNrYmVSaVlvbVJGc3RpT1FvMEYvdXRNVWJrVFlaVitWK1RTQjhOU2ZjWXhz?=
 =?utf-8?B?WWNBMHkxamVaT3hKZnYxUnVBb09XL3V6V1dNNXI0WDRLcEpkOEhVSmNpTWVB?=
 =?utf-8?B?U3lrbjBqZWJELzc5d2hvb2hpVHBIVS9HWDM4TE41M2M5MFcxQUNYOVBlNnZH?=
 =?utf-8?B?Umd2THE5NEZrZ3E3RjV6aWlIVFQ1a2VaUVE1WGxOTzRzbXRYTHk5bVpOZUdr?=
 =?utf-8?B?b09tVVRsVS9tNllod1lKb3JXNWxuVEdzVzVwM3NZMHIzNXk0RWdMREVvbDRK?=
 =?utf-8?B?cVJ4Uk1wVHFJVThWQU4ybEs3RGlyWGFRNEpLL3lBa09yZy8zbFdzNElCSjdK?=
 =?utf-8?B?TDcyeVF2NHVBelNBS2E2THdiTnVwU2xHbUVYOUpJbVRkMThvZGo2V3NXV3lG?=
 =?utf-8?B?V2xDMHA0L1lQREc3MGhza0pTWnorNE1DNGlJK0NzSUJPdVA4aFB6bjlEWEx5?=
 =?utf-8?B?VFAzeHpGYmhBS3NYTTJGU2liY3hPakVmZmJyZmxQUU5xVzNpL1VxeFVsTU1H?=
 =?utf-8?B?bTZ2enFrRTFTS202eFVTT3psRXVDVUxZZFMwZHREeFlSZG95ZGhHeGl5MXlD?=
 =?utf-8?B?aExHaDViaUprQi9uc3hwaXEvMkNodnh4MDFhTy9BMlpPd0NnVFY3c2x2MEp0?=
 =?utf-8?B?cUxxMnBpeVNZaE5UMUpUaUFqTW5RYlJSaXdYUC9CK2cwNWF6UmNPaHkrVHFx?=
 =?utf-8?B?akRnMEs2b3BMUkFVQklJK1kyeTlOaDl3dEJ6Z0VNbDBzREQxSjdyMFBMeDlR?=
 =?utf-8?B?YWtoUXl3bGp6S3krSkNqcmsxNi9aWGZNZ2d1bGlWeURFNXJGa0IyNkZNSy83?=
 =?utf-8?B?d3lmL3NBdS8vRWRkY1dQUlF2cFNWSGc4YW10aTRMc3NHS2JFRjhkcDFQSmNM?=
 =?utf-8?B?eTYvUDhQd3JPaU10bWxDTU80WWR5MzRqQldqTktVWElmV0xyUVVZYlovSW5S?=
 =?utf-8?B?ODR2T2xwWjluN2o1U2xVWnlQRUg0Tm1oci83QVJCSU5wZ2pwbkF3YzJpb2tl?=
 =?utf-8?B?czRFOUZIVFZ0N0VKQU1UT21KSFBlZCtJZ0FGU0hrWWRpUG4rc1luWDUwK3c5?=
 =?utf-8?B?a2hkS004OFRmcGw0cXE2MGtaQjNZNDBrSWFoSkc1VnB1a1NXMkI0TzQzYTF1?=
 =?utf-8?B?eXE4dHdadXFWTy92TUd4c1Z0OHIyczVxRElhMkpCRnEzL3U3MXFaZlhxMnlG?=
 =?utf-8?B?MWR4WHFWcTlVWkNjOWNnaFpsS2F0YXVpWG93bHVRM05XWS9wVFRTNzBwU3Ba?=
 =?utf-8?B?aFByR002ZDFTVmJZZG4xT3NZeHd2VGNqc3RoZ3MvOHVhUjdKTEl5TG1TdE0v?=
 =?utf-8?B?SXEwcTVrVzdkS1VZWHNreC9vdzRTMHZwRTNmcGJtazJVUFFmN1hiN1llcjU5?=
 =?utf-8?B?dmc1b2FtZGMzV0hmY0paRGtUcmJyWXNCbUxOWXhpczVQMXZWSUpWelY2MzZU?=
 =?utf-8?B?WDRBOVlOOUxyeURiL1FEcUUrZXVoaThJM1FzeHJzVDhiWHhTaUVJM2R2ZWpU?=
 =?utf-8?B?a0RCdGxtZnBueWdVNHZScFptcVBIUytUYVd0bE1jaGhJQlRpMnoyOWRWQzVG?=
 =?utf-8?B?YmwzOEs4NHc1WXZDVGg0bEY1VlB2NDBhdWVMSFJZMklsM3RYdTQzSVB2NDVp?=
 =?utf-8?B?ZTRsVktwdU5SQTlManhoRUFycU1FZk1vRjRFTmVRMy90UDlpWERkQlpSYVlo?=
 =?utf-8?B?U1VOSDFYODF1V01FZWFscE4rUFZENkx0NStJQVg2Ukdnemt3UzRwbm5reDZo?=
 =?utf-8?B?MitlblFSaTJSSFJmVnNwTUhmdi84Y3pYdDRsRU5nb2ZnYjROQ3VtQjBXbTBK?=
 =?utf-8?B?dHhVay9UZDRrdENpYnF2ZVRlVUxTUGpZSDdxTFdQMTNxQzFPOE5aeDl5NUJn?=
 =?utf-8?B?T3J4QnhjVFBJMmo4T3ZaSVMyV015UXFmM1FkRDFGTDRaUUtJYk9PNEdnbElx?=
 =?utf-8?B?S2VHazdmejBLbUQ3U1ZEZVhBMXJZY2tCLzBKUEJwRG5hdXU2ZWdqcUlNSzdj?=
 =?utf-8?B?Z0JvZDR5MC81cGpGek5uZkhQUU9TT2FJYUNVc09DalZsRjU2U1Jua0s0elcx?=
 =?utf-8?Q?N1z83pfLhuf+l6MD2f?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: m0+KnLB/MrSWt3VOFvRecQw8g0DcPhZvNtWFr4puCQa0tXkFR4ZoHdy4tdb+vL5OTCgQxOfXMMT2hj022ebLgtHtvdUzk6fC7JOIH6qcVCmren94XDxyXZifgVn6NcAMiIstpEoqP0FIa+JAdrHSYIByQ6iUlfALl/fnX+C0A1ordnV3KSxQY3gKBuo/qIFxwPmvnKmSDmv22jj3JLtP1xgbxMu7WTS75JkzWg8eEDijhxIwphp0X9W8O7ydhhc5gMSd8deBsE6OfyNzX1sRJ4jPy7dq6BdAaq5shaLhl2ZfYKTQQjSZnAPG5CrXvPxFkSDhSmGu0FZOD1ApEDbTgg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB824491.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c67b1c8-0bec-48c1-29a2-08df565f47c2
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 01:45:33.4819 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sRO1NYoLn2L9ClRszEfwNi9K0O3b7cKSf8saWTnestGTjsPYesSStSGUrDK3qWFarMYzqKMpzvsmP5jqBmk5vg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7411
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogS29yYmEsIFByemVteXNs
YXcgPHByemVteXNsYXcua29yYmFAaW50ZWwuY29tPg0KPiBTZW50OiBUaHVyc2RheSwgTm92ZW1i
ZXIgMTIsIDIwMjYgNjozMiBBTQ0KPiBUbzogc2FzaGlrby1yZXZpZXdzQGxpc3RzLmxpbnV4LmRl
djsgaW50ZWwtd2lyZWQtbGFuQGxpc3RzLm9zdW9zbC5vcmcNCj4gU3ViamVjdDogUkU6IFtQQVRD
SCBpd2wtbmV4dCB2MyAyLzJdIGlkcGY6IGFkZCBkaXJlY3QgVHggdGltZXN0YW1wIHJlYWRvdXQN
Cj4gDQo+IA0KPiANCj4gDQo+ID4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gPiBGcm9t
OiBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiA+IFNl
bnQ6IFRodXJzZGF5LCBOb3ZlbWJlciAxMiwgMjAyNiAyOjIzIFBNDQo+ID4gVG86IEtvcmJhLCBQ
cnplbXlzbGF3IDxwcnplbXlzbGF3LmtvcmJhQGludGVsLmNvbT47DQo+ID4gaW50ZWwtd2lyZWQt
bGFuQGxpc3RzLm9zdW9zbC5vcmcNCj4gPiBTdWJqZWN0OiBSZTogW1BBVENIIGl3bC1uZXh0IHYz
IDIvMl0gaWRwZjogYWRkIGRpcmVjdCBUeCB0aW1lc3RhbXANCj4gPiByZWFkb3V0DQo+ID4NCj4g
PiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3Vu
ZCAzIHBvdGVudGlhbA0KPiA+IGlzc3VlcyB0byBjb25zaWRlcjoNCj4gPiAtIFtIaWdoXSBpZHBm
OiBwcmVtYXR1cmUgaWRwZl9wdHBfcmVsZWFzZSgpIGJlZm9yZSB2cG9ydCBzdG9wIGluDQo+ID4g
ICBpZHBmX3ZjX2NvcmVfZGVpbml0KCkNCj4gPiAtIFtNZWRpdW1dIGlkcGY6IHN0YWxlIFcxQyBy
ZWFkaW5lc3MgYml0cyBsZWZ0IHNldCBhZnRlciBsYXRjaCB0aW1lb3V0DQo+ID4gICBvciBmbHVz
aA0KPiA+IC0gW01lZGl1bV0gaWRwZjogbWlzc2luZyBJRFBGX1ZQT1JUX1VQIGNoZWNrIGluDQo+
ID4gICBpZHBmX3B0cF90eF90c3RhbXBfc3RhcnQoKSBhbmQgbW9kZSBzZXQNCj4gPiAtLQ0KPiA+
DQo+ID4gY29tbWl0IDQxMDNlNjc3MTE2OTRlNzJkOGUyODI4ZDk5NTE0Y2NmNTFjZDJmMDcNCj4g
PiBBdXRob3I6IFByemVteXNsYXcgS29yYmEgPHByemVteXNsYXcua29yYmFAaW50ZWwuY29tPg0K
PiA+DQo+ID4gaWRwZjogYWRkIGRpcmVjdCBUeCB0aW1lc3RhbXAgcmVhZG91dA0KPiA+DQo+ID4g
VGhpcyBjb21taXQgYWRkcyBkaXJlY3QgQkFSIHJlZ2lzdGVyIGFjY2VzcyBmb3IgcmVhZGluZyBU
eCB0aW1lc3RhbXBzDQo+ID4gdmlhIGEgcGVyaW9kaWMgMTAwIHVzIGhydGltZXIsIGFsb25nIHdp
dGggd3JpdGUtMS10by1jbGVhciByZWFkaW5lc3MNCj4gPiBiaXRtYXAgaGFuZGxpbmcgYW5kIGEg
NTAwIG1zIGV4cGlyYXRpb24gdGltZW91dCBmb3IgdW5sYXRjaGVkIHJlcXVlc3RzLg0KPiA+DQo+
ID4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWRwZi9pZHBmX3B0
cC5jDQo+ID4gPiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lkcGYvaWRwZl9wdHAuYw0K
PiA+ID4gaW5kZXggZGYyZGE0MzBmZjI4Zi4uNWQ3NDVhNTNkNjg2NSAxMDA2NDQNCj4gPiA+IC0t
LSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lkcGYvaWRwZl9wdHAuYw0KPiA+ID4gKysr
IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWRwZi9pZHBmX3B0cC5jDQo+ID4NCj4gPiBb
IC4uLiBdDQo+ID4NCj4gPiA+IEBAIC04NTEsMTkgKzkyNSwyOTYgQEAgaW50IGlkcGZfcHRwX3Jl
cXVlc3RfdHMoc3RydWN0IGlkcGZfdHhfcXVldWUNCj4gPiA+ICp0eF9xLCBzdHJ1Y3Qgc2tfYnVm
ZiAqc2tiLA0KPiA+DQo+ID4gWyAuLi4gXQ0KPiA+DQo+ID4gPiArCQkvKiBBIGxhdGNoIHdpdGgg
bm8gdGltZXN0YW1wIGlzIGtlcHQgaW4gdXNlIHVudGlsIGl0cyBkZWFkbGluZQ0KPiA+ID4gKwkJ
ICogcGFzc2VzLCBhcyB0aGUgaGFyZHdhcmUgbWF5IHN0aWxsIGJlIGFib3V0IHRvIHJlcG9ydCBp
dC4NCj4gPiA+ICsJCSAqIE9uY2UgaXQgZG9lcywgZHJvcCBpdHMgcmVhZGluZXNzIGJpdCBhcyB3
ZWxsLCBzbyB0aGF0IHRoZQ0KPiA+ID4gKwkJICogbmV4dCB1c2VyIG9mIHRoZSBpbmRleCBpcyBu
b3QgZ2l2ZW4gYSBzdGFsZSB0aW1lc3RhbXAgaWYNCj4gPiA+ICsJCSAqIHRoZSBoYXJkd2FyZSBy
ZXBvcnRzIG9uZSBhZnRlciB0aGUgbGF0Y2ggaGFzIGJlZW4NCj4gcmVjbGFpbWVkLg0KPiA+ID4g
KwkJICovDQo+ID4gPiArCQlpZiAoIXB0cF90eF90c3RhbXAtPnRzdGFtcCkgew0KPiA+ID4gKwkJ
CWlmICh0aW1lX2lzX2FmdGVyX2ppZmZpZXMocHRwX3R4X3RzdGFtcC0+ZGVhZGxpbmUpKQ0KPiA+
ID4gKwkJCQljb250aW51ZTsNCj4gPiA+ICsNCj4gPiA+ICsJCQljbGVhcl9tYXAgfD0gQklUX1VM
TChpZHgpOw0KPiA+ID4gKwkJfQ0KPiA+ID4gKw0KPiA+ID4gKwkJbGlzdF9tb3ZlKCZwdHBfdHhf
dHN0YW1wLT5saXN0X21lbWJlciwgJmRvbmUpOw0KPiA+ID4gKwl9DQo+ID4gPiArDQo+ID4gPiAr
CS8qIFRoZSBpbmRleGVzIGFyZSBub3QgcmVjeWNsZWQgYmVmb3JlIHRoZSBzcGxpY2UgYmVsb3cs
IHNvIHRoZSBiaXRzDQo+ID4gPiArCSAqIG9mIGV2ZXJ5IGxhdGNoIHJlYWQgYWJvdmUgY2FuIGJl
IGRyb3BwZWQgaW4gYSBzaW5nbGUgd3JpdGUuDQo+ID4gPiArCSAqLw0KPiA+ID4gKwlpZHBmX3B0
cF9jbGVhcl90eF90c3RhbXBfcmVhZHkodHN0YW1wX2NhcHMsIGNsZWFyX21hcCk7DQo+ID4NCj4g
PiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gPiBDYW4gYSBwYWNrZXQgdGhhdCBsYXRjaGVzIGluIGhh
cmR3YXJlIGFmdGVyIGl0cyBkZWFkbGluZSBleHBpcmVzIChvcg0KPiA+IGFmdGVyDQo+ID4gaWRw
Zl9wdHBfdHhfdHN0YW1wX3N0b3AoKSBmbHVzaGVzIGxhdGNoZXNfaW5fdXNlKSBsZWF2ZSBpdHMN
Cj4gPiB3cml0ZS0xLXRvLWNsZWFyIHJlYWRpbmVzcyBiaXQgc2V0IHdoaWxlIHRoZSBsYXRjaCBz
aXRzIG9uIGxhdGNoZXNfZnJlZT8NCj4gPg0KPiA+IEJlY2F1c2UgcmVhZGluZXNzX2FkZHJfbCBh
bmQgcmVhZGluZXNzX2FkZHJfaCBhcmUgd3JpdGUtMS10by1jbGVhciwNCj4gPiBjYWxsaW5nDQo+
ID4gaWRwZl9wdHBfY2xlYXJfdHhfdHN0YW1wX3JlYWR5KCkgd2hlbiB0aGUgZGVhZGxpbmUgZXhw
aXJlcyAob3Igd2hlbg0KPiA+IEhXVFNUQU1QX1RYX09GRiBmbHVzaGVzIGxhdGNoZXNfaW5fdXNl
IG9uIGEgbGl2ZSB2cG9ydCkgaXMgYSBuby1vcCBmb3INCj4gPiBhbnkgaW4tZmxpZ2h0IHBhY2tl
dCB3aG9zZSByZWFkaW5lc3MgYml0IGlzIHN0aWxsIDAgaW4gaGFyZHdhcmUuICBJZg0KPiA+IHRo
YXQgcXVldWVkIHBhY2tldCBmaW5pc2hlcyB0cmFuc21pc3Npb24gYWZ0ZXJ3YXJkcyAoZm9yIGV4
YW1wbGUsDQo+ID4gYWZ0ZXIgU09fVFhUSU1FIHBhY2luZyBvciBmbG93IGNvbnRyb2wpLCB0aGUg
aGFyZHdhcmUgc2V0cyBib3RoIHRoZQ0KPiA+IHJlYWRpbmVzcyBiaXQgYW5kIElEUEZfUFRQX1RY
X1RTVEFNUF9MX1ZBTElEX00gd2hpbGUgdGhlIGxhdGNoIGlzIG9uDQo+ID4gbGF0Y2hlc19mcmVl
LCBzbyB0aGUgbmV4dCBwYWNrZXQgYWxsb2NhdGVkIHRoYXQgaW5kZXggd2lsbCByZXBvcnQgdGhl
DQo+ID4gcHJldmlvdXMgcGFja2V0J3Mgc3RhbGUgdGltZXN0YW1wLg0KPiA+DQo+ID4gQ2xlYXJp
bmcgc3RhbGUgcmVhZGluZXNzIGJpdHMgaW4gaWRwZl9wdHBfZ2V0X3R4X3RzdGFtcF9kaXJlY3Qo
KSBmb3INCj4gPiBiaXRzIG5vdCBjdXJyZW50bHkgaW4gbGF0Y2hlc19pbl91c2UgKGFuZCBpbg0K
PiA+IGlkcGZfcHRwX3R4X3RzdGFtcF9zdGFydCgpKSB3b3VsZCBhdm9pZCBoYW5kaW5nIG91dCBh
IGxhdGNoIHdpdGggYSBwZW5kaW5nDQo+IGhhcmR3YXJlIHRpbWVzdGFtcC4NCj4gPg0KPiANCj4g
V2UgYWxyZWFkeSBjbGVhciB0aGUgYml0IG9uIGJvdGggcGF0aHMsIHRoZSB0aW1lb3V0IHBhdGgg
aXMgZm9yIHBhY2tldHMNCj4gZHJvcHBlZCBpbiB0aGUgZGV2aWNlLCBhbmQgdGhlIGZsdXNoIHJh
Y2UgaXMgYSBtaWNyb3NlY29uZC1zY2FsZSB3aW5kb3cgdGhlDQo+IGhhcmR3YXJlIGdpdmVzIHVz
IG5vIHdheSB0byBjbG9zZS4NCj4gV29uJ3QgZml4IGluIHRoaXMgc2VyaWVzDQo+IA0KPiA+IFsg
Li4uIF0NCj4gPg0KPiA+ID4gK3ZvaWQgaWRwZl9wdHBfdHhfdHN0YW1wX3N0YXJ0KHN0cnVjdCBp
ZHBmX3Zwb3J0ICp2cG9ydCkgew0KPiA+ID4gKwlpZiAoIWlkcGZfcHRwX2lzX3Zwb3J0X3R4X3Rz
dGFtcF9lbmEodnBvcnQpIHx8DQo+ID4gPiArCSAgICB2cG9ydC0+dHhfdHN0YW1wX2NhcHMtPmFj
Y2VzcyAhPSBJRFBGX1BUUF9ESVJFQ1QpDQo+ID4gPiArCQlyZXR1cm47DQo+ID4gPiArDQo+ID4g
PiArCS8qIFRoZSBjYWxsYmFjayByZS1hcm1zIGl0c2VsZiwgc28gaXQgbXVzdCBiZSBmaW5pc2hl
ZCBiZWZvcmUgdGhlIHRpbWVyDQo+ID4gPiArCSAqIGlzIHN0YXJ0ZWQgYWdhaW4sIGUuZy4gd2hl
biBvbmx5IHRoZSBSeCBmaWx0ZXIgaXMgYmVpbmcgY2hhbmdlZC4NCj4gPiA+ICsJICovDQo+ID4g
PiArCWlmIChSRUFEX09OQ0UodnBvcnQtPnRzdGFtcF9jb25maWcudHhfdHlwZSkgPT0NCj4gSFdU
U1RBTVBfVFhfT04pIHsNCj4gPiA+ICsJCWhydGltZXJfY2FuY2VsKCZ2cG9ydC0+dHhfdHN0YW1w
X3RpbWVyKTsNCj4gPiA+ICsJCWhydGltZXJfc3RhcnQoJnZwb3J0LT50eF90c3RhbXBfdGltZXIs
DQo+ID4gPiArCQkJICAgICAgSURQRl9QVFBfVFhfVFNUQU1QX1BFUklPRF9OUywNCj4gPiA+ICsJ
CQkgICAgICBIUlRJTUVSX01PREVfUkVMX1NPRlQpOw0KPiA+ID4gKwl9DQo+ID4gPiArfQ0KPiA+
DQo+ID4gWyAuLi4gXQ0KPiA+DQo+ID4gPiBAQCAtOTIzLDEyICsxMjc0LDIxIEBAIGludCBpZHBm
X3B0cF9zZXRfdGltZXN0YW1wX21vZGUoc3RydWN0DQo+IGlkcGZfdnBvcnQgKnZwb3J0LA0KPiA+
ID4gIAljYXNlIEhXVFNUQU1QX1RYX09OOg0KPiA+ID4gIAkJaWYgKCFpZHBmX3B0cF9pc192cG9y
dF90eF90c3RhbXBfZW5hKHZwb3J0KSkNCj4gPiA+ICAJCQlyZXR1cm4gLUVJTlZBTDsNCj4gPiA+
ICsNCj4gPiA+ICAJCWJyZWFrOw0KPiA+ID4gIAlkZWZhdWx0Og0KPiA+ID4gIAkJcmV0dXJuIC1F
SU5WQUw7DQo+ID4gPiAgCX0NCj4gPiA+DQo+ID4gPiAtCXZwb3J0LT50c3RhbXBfY29uZmlnLnR4
X3R5cGUgPSBjb25maWctPnR4X3R5cGU7DQo+ID4gPiArCS8qIFB1Ymxpc2ggdGhlIG5ldyBtb2Rl
IGZpcnN0LCBzbyB0aGF0IHRoZSBUeCBwYXRoIHN0b3BzIGhhbmRpbmcgb3V0DQo+ID4gPiArCSAq
IGxhdGNoZXMsIHRoZW4gZmx1c2ggdGhlIG9uZXMgdGhhdCBhcmUgc3RpbGwgd2FpdGluZy4NCj4g
PiA+ICsJICovDQo+ID4gPiArCVdSSVRFX09OQ0UodnBvcnQtPnRzdGFtcF9jb25maWcudHhfdHlw
ZSwgY29uZmlnLT50eF90eXBlKTsNCj4gPiA+ICsJaWYgKGNvbmZpZy0+dHhfdHlwZSA9PSBIV1RT
VEFNUF9UWF9PTikNCj4gPiA+ICsJCWlkcGZfcHRwX3R4X3RzdGFtcF9zdGFydCh2cG9ydCk7DQo+
ID4gPiArCWVsc2UNCj4gPiA+ICsJCWlkcGZfcHRwX3R4X3RzdGFtcF9zdG9wKHZwb3J0KTsNCj4g
PiA+ICsNCj4gPiA+ICAJaWRwZl9wdHBfc2V0X3J4X3RzdGFtcCh2cG9ydCwgY29uZmlnLT5yeF9m
aWx0ZXIpOw0KPiA+ID4gIAkqY29uZmlnID0gdnBvcnQtPnRzdGFtcF9jb25maWc7DQo+ID4NCj4g
PiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gPiBDYW4gaWRwZl9od3RzdGFtcF9zZXQoKSAtPiBpZHBm
X3B0cF9zZXRfdGltZXN0YW1wX21vZGUoKSBzdGFydA0KPiA+IHZwb3J0LT50eF90c3RhbXBfdGlt
ZXIgYW5kIGRlcmVmZXJlbmNlIGEgTlVMTCByc3JjLT5yeHFfZ3JwcyB3aGVuIHRoZQ0KPiA+IHZw
b3J0LT52cG9ydA0KPiA+IGlzIGRvd24/DQo+ID4NCj4gPiBpZHBmX2h3dHN0YW1wX3NldCgpIG9u
bHkgY2hlY2tzIHZwb3J0LT5saW5rX3VwLCB3aGljaA0KPiA+IGlkcGZfaGFuZGxlX2V2ZW50X2xp
bmsoKSBzZXRzIGV2ZW4gd2hpbGUgSURQRl9WUE9SVF9VUCBpcyBjbGVhciBhbmQNCj4gPiBxdWV1
ZXMgYXJlIG5vdCBhbGxvY2F0ZWQuICBDYWxsaW5nIGlkcGZfcHRwX3NldF90aW1lc3RhbXBfbW9k
ZSgpIGluDQo+ID4gdGhhdCBzdGF0ZSBhcm1zIHR4X3RzdGFtcF90aW1lciBvbiBhIHN0b3BwZWQg
dnBvcnQgYW5kIHRoZW4gY3Jhc2hlcyBpbg0KPiA+IGlkcGZfcHRwX3NldF9yeF90c3RhbXAoKSB3
aGVuIGluZGV4aW5nIHJzcmMtPnJ4cV9ncnBzLg0KPiA+DQo+ID4gQWxzbywgd2hlbiBhIHZwb3J0
IGlzIHJlb3BlbmVkLCBpZHBmX3Zwb3J0X29wZW4oKSBjYWxscw0KPiA+IGlkcGZfcHRwX3R4X3Rz
dGFtcF9zdGFydCh2cG9ydCkgYmVmb3JlIGlkcGZfdXBfY29tcGxldGUoKSBzZXRzDQo+ID4gSURQ
Rl9WUE9SVF9VUCwgYW5kIG5ldmVyIGNhbGxzIGlkcGZfcHRwX3NldF9yeF90c3RhbXAoKSB0byBy
ZXN0b3JlIHRoZQ0KPiA+IFBUUCBmbGFnIG9uIHRoZSBuZXdseSBhbGxvY2F0ZWQgUnggcXVldWVz
Lg0KPiANCj4gVGhlIHJ4cV9ncnBzIGRlcmVmZXJlbmNlIGFuZCB0aGUgUnggUFRQIGZsYWcgbm90
IGJlaW5nIHJlc3RvcmVkIG9uIHJlb3BlbiBhcmUNCj4gYm90aCBpbiB0aGUgZXhpc3RpbmcgUngg
dGltZXN0YW1wIGNvZGUsIG5vdCBpbiB0aGlzIHBhdGNoLCBzbyB0aGV5IGZpdCBiZXR0ZXIgYXMg
YQ0KPiBzZXBhcmF0ZSBmaXguDQo+IFdvbid0IGZpeCBpbiB0aGlzIHNlcmllcw0KPiA+DQo+ID4g
PiBAQCAtMTAzNSw4ICsxMzk1LDE5IEBAIHN0YXRpYyB2b2lkDQo+ID4gPiBpZHBmX3B0cF9yZWxl
YXNlX3Zwb3J0X3RzdGFtcChzdHJ1Y3QgaWRwZl92cG9ydCAqdnBvcnQpICB7DQo+ID4gPiAgCXN0
cnVjdCBpZHBmX3B0cF90eF90c3RhbXAgKnB0cF90eF90c3RhbXAsICp0bXA7DQo+ID4gPiAgCXN0
cnVjdCBsaXN0X2hlYWQgKmhlYWQ7DQo+ID4gPiArCXU2NCBjbGVhcl9tYXAgPSAwOw0KPiA+ID4N
Cj4gPiA+IC0JY2FuY2VsX3dvcmtfc3luYygmdnBvcnQtPnRzdGFtcF90YXNrKTsNCj4gPiA+ICsJ
c3dpdGNoICh2cG9ydC0+dHhfdHN0YW1wX2NhcHMtPmFjY2Vzcykgew0KPiA+ID4gKwljYXNlIElE
UEZfUFRQX01BSUxCT1g6DQo+ID4gPiArCQljYW5jZWxfd29ya19zeW5jKCZ2cG9ydC0+dHN0YW1w
X3Rhc2spOw0KPiA+ID4gKwkJYnJlYWs7DQo+ID4gPiArCWNhc2UgSURQRl9QVFBfRElSRUNUOg0K
PiA+ID4gKwkJaHJ0aW1lcl9jYW5jZWwoJnZwb3J0LT50eF90c3RhbXBfdGltZXIpOw0KPiA+ID4g
KwkJYnJlYWs7DQo+ID4gPiArCWNhc2UgSURQRl9QVFBfTk9ORToNCj4gPiA+ICsJZGVmYXVsdDoN
Cj4gPiA+ICsJCWJyZWFrOw0KPiA+ID4gKwl9DQo+ID4gPg0KPiA+ID4gIAkvKiBSZW1vdmUgbGlz
dCB3aXRoIGZyZWUgbGF0Y2hlcyAqLw0KPiA+ID4gIAlzcGluX2xvY2tfYmgoJnZwb3J0LT50eF90
c3RhbXBfY2Fwcy0+bGF0Y2hlc19sb2NrKTsNCj4gPg0KPiA+IFsgLi4uIF0NCj4gPg0KPiA+ID4g
QEAgLTEwNjEsNiArMTQzNiwxMCBAQCBzdGF0aWMgdm9pZA0KPiBpZHBmX3B0cF9yZWxlYXNlX3Zw
b3J0X3RzdGFtcChzdHJ1Y3QgaWRwZl92cG9ydCAqdnBvcnQpDQo+ID4gPiAgCX0NCj4gPiA+ICAJ
dTY0X3N0YXRzX3VwZGF0ZV9lbmQoJnZwb3J0LT50c3RhbXBfc3RhdHMuc3RhdHNfc3luYyk7DQo+
ID4gPg0KPiA+ID4gKwlpZiAodnBvcnQtPnR4X3RzdGFtcF9jYXBzLT5hY2Nlc3MgPT0gSURQRl9Q
VFBfRElSRUNUKQ0KPiA+ID4gKwkJaWRwZl9wdHBfY2xlYXJfdHhfdHN0YW1wX3JlYWR5KHZwb3J0
LT50eF90c3RhbXBfY2FwcywNCj4gPiA+ICsJCQkJCSAgICAgICBjbGVhcl9tYXApOw0KPiA+ID4g
Kw0KPiA+ID4gIAlzcGluX3VubG9ja19iaCgmdnBvcnQtPnR4X3RzdGFtcF9jYXBzLT5sYXRjaGVz
X2xvY2spOw0KPiA+ID4NCj4gPiA+ICAJa2ZyZWUodnBvcnQtPnR4X3RzdGFtcF9jYXBzKTsNCj4g
Pg0KPiA+IFtTZXZlcml0eTogSGlnaF0NCj4gPiBDYW4gaWRwZl92Y19jb3JlX2RlaW5pdCgpIGZy
ZWUgdnBvcnQtPnR4X3RzdGFtcF9jYXBzIHdoaWxlIFR4IHF1ZXVlcw0KPiA+IGFuZCBuZG9faHd0
c3RhbXBfc2V0IGFyZSBzdGlsbCBhY3RpdmU/DQo+ID4NCj4gPiBkcml2ZXJzL25ldC9ldGhlcm5l
dC9pbnRlbC9pZHBmL2lkcGZfdmlydGNobmwuYzppZHBmX3ZjX2NvcmVfZGVpbml0KCkgew0KPiA+
ICAgICAuLi4NCj4gPiAJaWRwZl9wdHBfcmVsZWFzZShhZGFwdGVyKTsNCj4gPiAJaWRwZl9kZWlu
aXRfdGFzayhhZGFwdGVyKTsNCj4gPiAgICAgLi4uDQo+ID4gfQ0KPiA+DQo+ID4gRHVyaW5nIGlk
cGZfcmVtb3ZlKCkgYW5kIGlkcGZfc2h1dGRvd24oKSwgaWRwZl9wdHBfcmVsZWFzZSgpIHJ1bnMN
Cj4gPiBiZWZvcmUNCj4gPiBpZHBmX2RlaW5pdF90YXNrKCkgc3RvcHMgdGhlIHZwb3J0cyBhbmQg
dW5yZWdpc3RlcnMgdGhlIG5ldGRldnMsIGFuZA0KPiA+IHdpdGhvdXQgaG9sZGluZyB2cG9ydF9j
dHJsX2xvY2s6DQo+ID4NCj4gPiBDUFUwICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IENQVTENCj4gPiBpZHBmX3ZjX2NvcmVfZGVpbml0KCkNCj4gPiAgIGlkcGZfcHRwX3JlbGVhc2Uo
KQ0KPiA+ICAgICBpZHBmX3B0cF9yZWxlYXNlX3Zwb3J0X3RzdGFtcCgpDQo+ID4gICAgICAgaHJ0
aW1lcl9jYW5jZWwoJnR4X3RzdGFtcF90aW1lcikNCj4gPiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIGlkcGZfaHd0c3RhbXBfc2V0KCkNCj4gPiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgLi4uDQo+ID4gICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgaWRwZl9wdHBfdHhfdHN0YW1wX3N0YXJ0KCkNCj4gPiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGhydGltZXJfc3RhcnQoJnR4X3Rz
dGFtcF90aW1lcikNCj4gPiAgICAgICBrZnJlZSh2cG9ydC0+dHhfdHN0YW1wX2NhcHMpDQo+ID4g
ICAgICAgdnBvcnQtPnR4X3RzdGFtcF9jYXBzID0gTlVMTA0KPiA+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgPHNvZnRpcnE+DQo+ID4gICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIGlkcGZfcHRwX3R4X3RzdGFtcF90aW1lcl9jYigpDQo+ID4gICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaWRwZl9wdHBfZ2V0X3R4X3Rz
dGFtcF9kaXJlY3QoKQ0KPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgc3Bpbl9sb2NrKCZ0c3RhbXBfY2Fwcy0+Li4uKQ0KPiA+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgPC0tIE5VTEwgcG9pbnRlcg0KPiA+IGRlcmVmZXJl
bmNlDQo+ID4NCj4gPiBJbiBhZGRpdGlvbiwgYmVjYXVzZSB2cG9ydC0+dHN0YW1wX2NvbmZpZy50
eF90eXBlIHJlbWFpbnMNCj4gPiBIV1RTVEFNUF9UWF9PTiBhbmQgZWFjaCBxdWV1ZSdzIHR4X3Et
PmNhY2hlZF90c3RhbXBfY2FwcyBzdGlsbCBwb2ludHMNCj4gPiB0byB0aGUgZnJlZWQgc3RydWN0
dXJlIHVudGlsIGlkcGZfZGVpbml0X3Rhc2soKSAtPiBpZHBmX3Zwb3J0X3N0b3AoKQ0KPiA+IGRp
c2FibGVzIFR4LCBhbnkgcGFja2V0IHRyYW5zbWl0dGVkIG9yIGNvbXBsZXRlZCBpbiB0aGUgbWVh
bnRpbWUNCj4gPiBkZXJlZmVyZW5jZXMgZnJlZWQgdHhfcS0+Y2FjaGVkX3RzdGFtcF9jYXBzIGlu
IGlkcGZfcHRwX3JlcXVlc3RfdHMoKSBvcg0KPiBpZHBmX3R4X3JlYWRfdHN0YW1wKCkuDQo+ID4N
Cj4gDQo+IFRoZSBvcmRlcmluZyBleGlzdHMsIGJ1dCBpdCBpc24ndCBpbnRyb2R1Y2VkIGJ5IHRo
aXMgc2VyaWVzLiBpZHBmX3B0cF9yZWxlYXNlKCkNCj4gZm9sbG93ZWQgYnkgaWRwZl9kZWluaXRf
dGFzaygpIGhhcyBiZWVuIGluIGlkcGZfdmNfY29yZV9kZWluaXQoKSBmb3IgYSBsb25nDQo+IHRp
bWUuDQo+IFdvbid0IGZpeCBpbiB0aGlzIHNlcmllcw0KPiANCj4gPiAtLQ0KPiA+IFNhc2hpa28g
QUkgcmV2aWV3IMK3DQo+ID4gaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMTEy
MTIzNTAzLjIzNDUwOC0xLQ0KPiBwcnplbXlzbGF3LmtvcmINCj4gPiBhQGludGVsLmNvbT9wYXJ0
PTINCg0KVGVzdGVkLWJ5OiBTYW11ZWwgU2FsaW4gPFNhbXVlbC5zYWxpbkBpbnRlbC5jb20+DQo=
