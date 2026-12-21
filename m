Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044F4606A334
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 08:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WFX9eU03;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BhUXF1CA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1047405A2;
	Mon, 21 Dec 2026 08:56:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K9pgZuMlSJNN; Mon, 21 Dec 2026 08:56:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6E3D540520
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797843382;
	b=HbQESXyEB0Ly3vXa5bx0iGUUquU8DhwrqAaMQ8MAYkxugIgfDa5kNzh5ls2Ce1ZhwqxL
	 STAHrhrbvvi0HOA59yb11dWWxOwVkTleTT760Rg7dM5q/Q/1LKnCoMzS1AAcJiJRf9VPu
	 fhyeC401icRZiqAq9M6pjJOsAUHlCfDu1pl/34SF5sSJcFuW8UoqSUiiXT5jCglOgkY8y
	 dETl0ix3RbiH/9HcS9YCvku+WSSggaoaMbQTC6RQ9/knODXr8ov4G/Kt9RnrBQQC1dQK0
	 73bMwIibekhlpXYIpImnmIrcarwV970Z96wbPPB9iKRdpt6mHsoMjEKKAzR7ErcQbNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797843382;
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
	bh=kwaIGuWervCodcn+qGrZHAI679b+chcgMzg5dvuQxUk=;
	b=eCkYEJ4ZvAG0noK6KlIAZMNAGpz9gFMH1yqNAX9dsSSSz5EUxg3ZnFFgqUV1HrlYawtP
	 kYhP2/jibjOZfeCltUo6Vl1tZppbSJ0S1erbDaAr7YzlzRZ/OiTZisjwG8gEZFp7TDOa7
	 2vnWM0Nc7vdfQFsWeMdDsRN4k7TJGXPiBgcMmCx7hzBk/4g1maQ0+Mh/+6lQoHh9Fvqvu
	 s6HzGZin45TGtsEbAR0S9ZlcQV5dPKf2t9qUr5o1bJUF8FuKzhZUnzLasLJlOZYE9v7Fv
	 XGiSwHNhJUTMN/adeOiBKiPixmvvyZNJloYIKLdKlusxenjFlno93YCwAbkNmFrDl9g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797843382;
	bh=kwaIGuWervCodcn+qGrZHAI679b+chcgMzg5dvuQxUk=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WFX9eU03T4NajNRAfQp/4SWtdkaq3QxGmPOgj9Y7nGM6A7q5joS+6yswv7aMCviLw
	 RzF4gf09szapXDEvLQkP0q2Xo7fBoB9wFAKqLlT6D1ksdSteh3kk+8p5hA+8UqClm2
	 IR4Etc9JLYYhrV8ZPEtwyLOLG0O8es8L7uBETC6cGFFQB0EpB6SOy0XF/OintRN3Lx
	 nKrDMuOfz/U1bHQUMpZVzbJXHaF7zHLvnWtlsdwSOOSdh37xx5NQN0AMvF2h0MYTTt
	 K+RV6AjeA3g9gHAKqdvE3uHQa1DLQA6ZtmKAH/ABB/5pjYBKEq2vDUsL0vGLH/IAO0
	 Rrkiv+8bzoHxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E3D540520;
	Mon, 21 Dec 2026 08:56:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AB1ED3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 08:56:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3BB60400CD
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 08:56:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YyLL9jnfKHgo for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 08:56:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A8A8C40071
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.15
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=BhUXF1CA
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A8A8C40071
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 08:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797843380; x=1829379380;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=kwaIGuWervCodcn+qGrZHAI679b+chcgMzg5dvuQxUk=;
 b=BhUXF1CA380r50flDXvP5IGpvOxJVcL+PXiwrWot+sb0zgXfOiKwrozX
 3zWzDlTZxxXOV5q/EVtMYGLzFPOZfAKT0zDuh2H1M+wfC0b6dJBBYAhWU
 ujFdukdiAsviv+L+xmHCBaZAmWSiPkl9lrmGHddal8FG62N3isKAX/Ikr
 PuTEy7OGoKNEhNlJZrZ+Sczgj1JXXvaH1shK/6PSYqLEroLM/c0VnIUNb
 ieK1iw+vpLfxwi1XcrcWYMo2M8XaCazU6HGnY9FKV6yadzf9hov/i3Xre
 +9P0kmiUmpwazZw15qm9zHzM8o0iXFUrJOBHQZC21jP7SCqYsbPtaqZXv w==;
X-CSE-ConnectionGUID: 4RlRHcMJSFywITqgWzsi1Q==
X-CSE-MsgGUID: A4A46vE/Sayk4RukJf9/Zw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6926441"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6926441"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:55:06 -0800
X-CSE-ConnectionGUID: lvE7xya+QXC+DOov/q6cpA==
X-CSE-MsgGUID: mEMwASnxQ4ukgAkSiD4bJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10220670"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:55:05 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:55:04 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 00:55:04 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.48) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:55:04 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by SJ2PR11MB8404.namprd11.prod.outlook.com (2603:10b6:a03:53f::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 08:55:02 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 08:55:02 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: James Widner <jameswidner2@gmail.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>
CC: "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski,
 Maciej" <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "Kubalewski, Arkadiusz"
 <arkadiusz.kubalewski@intel.com>, Harshitha Ramamurthy
 <harshitha.ramamurthy@intel.com>, Przemyslaw Patynowski
 <przemyslawx.patynowski@intel.com>, Avinash Dayanand
 <avinash.dayanand@intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, "Mitch
 Williams" <mitch.a.williams@intel.com>
Subject: RE: [PATCH iwl-net 1/5] i40e: restore DCB state when port Tx suspend
 fails
Thread-Topic: [PATCH iwl-net 1/5] i40e: restore DCB state when port Tx suspend
 fails
Thread-Index: AQHdkPi+Vg1a3CmIM0uU5EG8mfMBG7dnLMsg
Date: Mon, 21 Dec 2026 08:55:02 +0000
Message-ID: <PH0PR11MB5902FF582523042D9569E343F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-2-jameswidner2@gmail.com>
In-Reply-To: <20261221030835.2626358-2-jameswidner2@gmail.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|SJ2PR11MB8404:EE_
x-ms-office365-filtering-correlation-id: 448a1eb7-d434-464c-d7cb-08df5f4019b8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|6133799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|11063799006|4143699003|56012099006|261102123227099003|38070700021;
x-microsoft-antispam-message-info: 2c8gvKp+FGMOMx82azdsbqjIxr8G29uFtQVeYfT4t2gDE2byVmsJ8ja73WEEBwxT4/0G09h2760G0NjaE4Yg7VzdmiZQCvO5DVXW/STt8PTZ7Qv7B0gyt1exH/zZoNrLYWIeVZBgJmckg0ebbxFZd8CI0mg6oH/hZgyfaSrwZZx+zeYda7P2IhVu1zLTNRCkkC8J6jVjQzAw7unger6Qhhmi+hfpcZ3k206GXdJTz7p0ALmRH4bDySb/VlNkx7CN6KfOdAPN6JR9d1b4Ex1oxrJ9YUGzObJSAOjGRjWq1A78cWUcQZWjGcj4Cs+1RTz8CP/gkW9ldUi2BqYd++BY5X5LDEip8/746extMbOQLgPbcl/NMGecDcZTKZI0C/AX4xJNXBLUzO03sBWHZ04RzSbPScHCQUjzl2POQbL+Fwqk8sY9GXrZtObADliyasr7HzEAt4j1DLcZ1WZFVhWNSAJ3arF1/b0JKVC+jj23oxkOjtgLxWc5qWNGBP1yBUrNNweakrOdvtZkm+QP8y9N2+Qj/vuP/+JIiWvCcyUmLGMbaXGKcdBD4SB64uqHb4qIvxnUIjX8MaQmX307DUe7S0o5uBfeEfQ/ZnPCcriMYXIsE6PoVRr79gGgUXBwrBEWYMvPDWsSLzhQjhrV+Xm3ja9lVFZ2IyickKizKCN70iewHq0MqDYJfOyc+YTwh8LjDspx7TFWQ9Je68vppnOu2K1jaxBOBlW4OeLHAFaVz30=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(6133799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(11063799006)(4143699003)(56012099006)(261102123227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?UdTb9ZTm8o8tcVfINRGQPyylzwN7Z3EXTzPKy4Iso/QXcl+2fZyI8oot6ICe?=
 =?us-ascii?Q?q09KbW0uHbE/4B4gyQvPDrJA0GqRsVIMmQTlMwPXWCFnUNEyLRvz0yFqtxdF?=
 =?us-ascii?Q?33KnRw/KLZC14QiA6c7jDOmR465l5A3zH11WmUmRbLPgNZ6Wh7aAcC+LLyci?=
 =?us-ascii?Q?H40HleHUN4iwwvs+/nKLySajlo+E6TkD03QhPnPg8iXZmU1cCO8qCUdk9j2J?=
 =?us-ascii?Q?D6wJmVCtIHDsW1RIQl9Dncr/WX9kniSa8P8PUSMIgKlIKfYV3A74O4Jgv7dF?=
 =?us-ascii?Q?0En3HkkVke6ehhVnQ9nBRRrj3Lh4i8xKT6cLJG9fJ0vTpEyqgH8Eo/pAJaLT?=
 =?us-ascii?Q?S+Z7/zYj0CU/bdOtkctTy+PndqGEV4EFmC/87Hdiv05dC970POW4xfDMGYAD?=
 =?us-ascii?Q?/osw8U6S4Pm4/YFashjIxSfbJQkBD7ub4vy97flAtsnjoTLr+MyOJekg3k3n?=
 =?us-ascii?Q?UQYZkpbJ0TToL7hBxDKGLCqqTYxXFXyuqXYJ6zKNYgm1fFzjCjTbKqXcJbpn?=
 =?us-ascii?Q?yuQ586XxZzIDT4tff9Et7Cl77gR9e8CiCKC9H1nGgba5gE5PRfD5oMatF9nN?=
 =?us-ascii?Q?Zm9fQQXO10rtUB330UpQ32Tuhxh6gSgrkckFAVcwxSzsiBSd2DQZ3kjIw4m8?=
 =?us-ascii?Q?DKHboz++sUCLP2Ez7OSod++ZUhEG19N6t+NxUAWc2Ca7LUCua4pwsgKQ0FDh?=
 =?us-ascii?Q?OhVMdrAJ6IMTDwqzTiQ8jZFHhoyiWBaKBZ2G0sJsYVjOYiZmr7srWWCpWUm4?=
 =?us-ascii?Q?QJue6OWEpazxxj91AFftmhP8YX8SjRww6wzlCstrsapyGiBCQvPlp2x6en/c?=
 =?us-ascii?Q?Ja6Xt+HekJBLST0uqcT6+YxLUXz7pf7wTsLsnlopVx0Pj34muynLiLDLSeg+?=
 =?us-ascii?Q?k7aoOpVjpKdzl9JxaIoVVguIaGfxuTn+3MpMH5l+jUZwbn9c0g0dw4Z5KWdA?=
 =?us-ascii?Q?Yx3rFxfANyPog8ehPPmz88k0nxLFfNFDQLwd2iSK2yLQNw/drlAJEpFnfuqm?=
 =?us-ascii?Q?KBvgCbPBeBpQgYXWXrTXaidYc/PBPJZAKjUoevcJ6g48+rSmRNEVX0ZmsMHM?=
 =?us-ascii?Q?dqkt5eMppV1OXHsWsnP/v3xIoRQ/DTPaDu9qXQt7GxTtmbzooL9ydnJEBUYP?=
 =?us-ascii?Q?Inx4qHkl0L6BO6z60GptQzRtV96u0IV8OpossD/iN9EdADFWRFSPqDIIMEu8?=
 =?us-ascii?Q?MCMGUSICWXtf8/syIYbnpKHl9dA3gJwhhzcix8bi+DIU0kplYTqPfYC4JUvj?=
 =?us-ascii?Q?LxHoP0G/LKd3aNedSNZN9oeT7VtWFGwODSk/kkZILMK1DQN9W+pKF2UiSBfC?=
 =?us-ascii?Q?Z2qmdjW6n0iIBwK5NA/GB1Jr6j617QIf8Srt0kvUO7eeEfIBMSwTNBCYOfXV?=
 =?us-ascii?Q?QBK2tm/PH/WreolDR85n/NsMF5togPXHlVPD8CNoQH2/6H/8yLjoaGQ/0sn+?=
 =?us-ascii?Q?cBhxmZdgcT0u2i+KUGzldvPRGvsMkI68jzYqHjN64yqSIgWSYrqRu4pOp+vE?=
 =?us-ascii?Q?DuGmAgCI6DhF6uOSZQN1sUuRM5/Z/Yz8fmihDIpQSCPKeaUa9PiNlgcHS8kb?=
 =?us-ascii?Q?ZUyPvq4h0zM3T5iFCngdBUSrDCG1N6zWkgZKbfle3xbXsQSCtGXCjCs4P1PJ?=
 =?us-ascii?Q?tXq9AdA4wjUbhFdw5bqie1iS6igAJHnMumKqamidgrSPD5oJbUzL5UTwKZwS?=
 =?us-ascii?Q?Yp5+0VQEb2XQ6D7LIo2h8bmi/vDS7X+vlLDNC79Tgnfca6JTF/Sd/yUVMcAq?=
 =?us-ascii?Q?PUdecdmc9A=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: g2E4aTfmLH97EslwotAmHJjS3qDnR+8w04QOIWCW9eEQPr2Gz6a+mgo+tod/LNtRnTfuQa3cDk2/vAKHckLgArTNBKC4kSMSgTOy58CaNArgdmGnQc8MxUGZonDn5ElqGxKn2o4d6dXlC4ab10i5zoJXkCjU+5nerhH2DA/pHpm0gGP89Au9lXbDNhJcHcJR1z0wIN1W5EwMEarwRpVAfsnJy+tbITD2qd2GA7cHxV2eTfW+i1M0C1pFib2gIKiXqlL90HLW+qgwOtz2Sg03I7MRhfiHxPP4N6nYAgYmvYQAxJE1bFZCyo7vquks9wX3IWMAqSCW1c1MfkLyLgyn8A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 448a1eb7-d434-464c-d7cb-08df5f4019b8
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 08:55:02.3853 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pmbT7fmKg9F9Naea04MO40g4fo/Ed60iM1EBM2Dgt7TT+GNveMzN/hKHouStsr8tvmspyoZ8tG9HjcYX2NjWCg8QBh0V4lH9t9ECAHZXaN8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8404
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



-----Original Message-----
From: James Widner <jameswidner2@gmail.com>=20
Sent: Monday, December 21, 2026 4:09 AM

>i40e_hw_dcb_config() sets or clears I40E_FLAG_DCB_ENA for the new
>configuration and sets __I40E_PORT_SUSPENDED before it asks the firmware
>to suspend port Tx. If Suspend Port Tx fails, a PF reset is requested
>and the error is returned, but both changes are left in place.
>
>This path is reached by a dcbnl request with the firmware LLDP agent
>disabled. A PF reset does not clear __I40E_PORT_SUSPENDED; until a later
>DCB reconfiguration does, i40e_vsi_stop_rings() does not wait for the
>queues to be disabled. I40E_FLAG_DCB_ENA keeps the rejected value until
>the requested reset has run; the rebuild normally calls
>i40e_init_pf_dcb(), which clears it.
>
>Save the previous flag value and, on failure, restore it and clear the
>suspended bit before requesting the reset. To do that, move the reset
>request from i40e_suspend_port_tx() into its only caller. The VSIs stay
>quiesced for the reset, as before.
>
>Tested on net with a KUnit run of i40e_hw_dcb_config() in a QEMU guest,
>the firmware replaced by a stub that fails the suspend: the bit and the
>flag stay changed without this patch and are restored with it. Not
>tested on hardware.
>
>This finding was researched and validated with substantial assistance
>from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
>Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
>and take responsibility for it.
>
>Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based =
DCB")
>Signed-off-by: James Widner <jameswidner2@gmail.com>
>---
>The requested PF reset did not run in the test (the service task was a
>stub); that it clears the flag but not the bit was read in the code, as
>was what skipping the queue-disable wait does on a running port.
>
>The test code and the logs are available on request.
>
> drivers/net/ethernet/intel/i40e/i40e_main.c | 15 ++++++++++-----
> 1 file changed, 10 insertions(+), 5 deletions(-)
>
>diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/eth=
ernet/intel/i40e/i40e_main.c
>index abbc71e81..4c092c6f4 100644
>--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
>+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
>@@ -6870,7 +6870,7 @@ static int i40e_resume_port_tx(struct i40e_pf *pf)
>  * i40e_suspend_port_tx - Suspend port Tx
>  * @pf: PF struct
>  *
>- * Suspend a port's Tx and issue a PF reset in case of failure.
>+ * Suspend a port's Tx.
>  **/
> static int i40e_suspend_port_tx(struct i40e_pf *pf)
> {
>@@ -6882,9 +6882,6 @@ static int 85(struct i40e_pf *pf)
> 		dev_info(&pf->pdev->dev,
> 			 "Suspend Port Tx failed, err %pe aq_err %s\n",
> 			 ERR_PTR(ret), libie_aq_str(pf->hw.aq.asq_last_status));
>-		/* Schedule PF reset to recover */
>-		set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
>-		i40e_service_event_schedule(pf);
> 	}
>=20
> 	return ret;
>@@ -7013,6 +7010,8 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i4=
0e_dcbx_config *new_cfg)
> 	 * and suspend port tx
> 	 */
> 	if (need_reconfig) {
>+		bool dcb_ena =3D test_bit(I40E_FLAG_DCB_ENA, pf->flags);
>+
> 		/* Enable DCB tagging only when more than one TC */
> 		if (new_numtc > 1)
> 			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
>@@ -7023,8 +7022,14 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i=
40e_dcbx_config *new_cfg)
> 		/* Reconfiguration needed quiesce all VSIs */
> 		i40e_pf_quiesce_all_vsi(pf);
> 		ret =3D i40e_suspend_port_tx(pf);
>-		if (ret)
>+		if (ret) {
>+			clear_bit(__I40E_PORT_SUSPENDED, pf->state);
>+			assign_bit(I40E_FLAG_DCB_ENA, pf->flags, dcb_ena);
>+			/* Schedule PF reset to recover */
>+			set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
>+			i40e_service_event_schedule(pf);
> 			goto err;

Hi James,

thanks for your patches.

Fix itself looks rather fine, but i'm rather skeptical about
making this function larger as it's already big enough.
Why all this failure handling (but dcb state restore)
cannot be place in i40e_suspend_port_tx?

>+		}
> 	}
>=20
> 	/* Configure Port ETS Tx Scheduler */
>--=20
>2.43.0


