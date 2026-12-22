Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075E8606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 14:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Rv2YW5SA;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fXTWfnZx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D83DF80DF6;
	Tue, 22 Dec 2026 14:14:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eMSNy5RdVtcf; Tue, 22 Dec 2026 14:14:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 07FF980DF8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797948874;
	b=P2pRx24HgAea//8cZrgmKjY/RQk2T3NRa6RPRHJ9oa20wd24G2zvWJCZAGS5cQNPF+mp
	 UgJRp1lcgQH303Mlml0I45Ha1MJ7NMqSTVCdsl0Mgk/xvvsYIqnyXpb1PrBxNa7C8sJ/p
	 QOdS1LNqCYA9HN7PhgGG/3SAztfzAjrBoCndlgLkOi3/xDUgaMyMmd1OEe6uzNXZmjViF
	 0VkRehMx63X0Y5kFdeiP4IUezw+pCFprtbrziW6Z5njXYgJkVJGzCznURbRiLFSbMND70
	 K6yXnEXymh0IoAsBEapjKey1qUsRXyeCjEv9Ol2wjq6R1vgorceYNRMD2vrOZ+AAUbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797948874;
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
	bh=cLyq79fXMzXcXEUy1igBvP4NF4Es2vPRJXiwRCO1uvE=;
	b=bpXLHNs2Nm4xYgPaJJJbFJw25B3AIVdt8A980v18mK2ApRr76cAR6DXx8JRPOjqN4aRT
	 EQAk3ERI1TxD/mXWdZ+P3Cl2tzy1BdIWWKQszIM+/KhllXGF8H/X6ylGzmczBM0az4rIr
	 OMFAt0T4VcgdGWJuk9wDvEr3dTqXa7sXc84BVcRgoyDkG6dGzks2CznTY3ndydRhVwchU
	 6j4ir58wNDEBgBb5ccLslx75tk//uSGqI1qcykgNy5vCAlMhRtyLsKrPmjoioiBO/GpfT
	 DHJroh0bObLYGtBrkjQNTI0KzV4CB7QxoZ2puecHElUZPkxgdfVtAVCjDe3MtaUCCJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fXTWfnZx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797948874;
	bh=cLyq79fXMzXcXEUy1igBvP4NF4Es2vPRJXiwRCO1uvE=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rv2YW5SAM6qESR9snMBHKtqTwMS/uJEQQ8ouW7lue0lJS1MTFz0DoYaGYOqjL2qWV
	 vTatNTbPFCtZrEQMZ6HFNSBhqbL+daHPg34PkLeqv2SPN7w/lIdg/aN1l5N2nhA6a2
	 F8thwmBikKaUmv8MaGvSBvWGTNMs1M85MfEjoH8M7F0Hwy/zt4KQ3P8wNq7UHEjNgG
	 XMBNglbnU2OZQyfxZzy43aQ0pbW0Xrpcf1PxDjZFzUKBqF+0jVQkx9f4pwQn5lt64n
	 hvbQ5nb8ELSjCTPzcbabQy5xsxNLtbjSbTbAk7d63r10TzX/6E+EEPefX/2uMyz72z
	 PBmg0my7b7KCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 07FF980DF8;
	Tue, 22 Dec 2026 14:14:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 468B5F3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:14:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 37D6480DF8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:14:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LrIDXRBvmSFV for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 14:14:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 488A680DF6
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.16
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.16;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=fXTWfnZx
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 488A680DF6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797948871; x=1829484871;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=cLyq79fXMzXcXEUy1igBvP4NF4Es2vPRJXiwRCO1uvE=;
 b=fXTWfnZxOBNmlOTdZwfUn/Kw9Lxk8xutyixg4VUnFuxqTVEN+R4ontMy
 lZcN9NIAqkhb6KOWrIpmnyCabnNKyiGORIq5I8f5aCHNfkhrgtbj3lI9Q
 /w3+f9QEKu/gWnvINrkCLgzEfhRkyhHXiOKw8adNYERa0JXnYY+0hLou/
 yHlMf5Fuem8Nn0t4QsfovWAWbfjwRo0VA9YXgzTkiP7CMNiichB0KkMKx
 KcEe0ms3/aSTAIMAV5hfx7zKUom73u4pqXA1HsOw3MB+3r788QKzl8I39
 kHGomasI5AcLAbYWnl3QqFFxvIXnjOnFZ4A6SlB2QQOJeavfoC7kQWepv g==;
X-CSE-ConnectionGUID: aYI8S1fhRiKeeviBUBr3Tg==
X-CSE-MsgGUID: QGxOy3nZSYe5Lyh7EMhgIw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7081453"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7081453"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:14:30 -0800
X-CSE-ConnectionGUID: ddzReTAlTpmlTpi6BXfAqA==
X-CSE-MsgGUID: c6roeHuUTReKD2JFYeF2cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18929705"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:14:29 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:14:29 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 06:14:29 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:14:28 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by BYAPR11MB607496.namprd11.prod.outlook.com
 (2603:10b6:a02:85::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 14:14:25 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 14:14:25 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Ivan Fedyunin <ivan.fedyunin@gmail.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>, 
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>, "Lobakin, Aleksander"
 <aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: RE: [PATCH iwl-net] e1000e: add Dell Latitude 5450 to disable K1 list
Thread-Topic: [PATCH iwl-net] e1000e: add Dell Latitude 5450 to disable K1 list
Thread-Index: AQHdkhrQ2nHLnzReOEKNS4KI9l9uabdpGTbw
Date: Tue, 22 Dec 2026 14:14:25 +0000
Message-ID: <CH3PR11MB566895E358987E0944BBD5328FE558A@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261222062300.62173-1-ivan.fedyunin@gmail.com>
In-Reply-To: <20261222062300.62173-1-ivan.fedyunin@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|BYAPR11MB607496:EE_
x-ms-office365-filtering-correlation-id: ca025735-a23d-443a-1e79-08df6035e22e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261021123027099003|261021121427099003|261021135927099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|6133799003|56012099006|5023799004|11063799006;
x-microsoft-antispam-message-info: FnhBgraUqTLTepNLlbsxMBnZJe5+E4zIA59qI1+agK6ZfODpRtf1H1lxfIU4CwWcCHLz6Xq/+W36JVmBKXyBkSZmqxpdyth9w+EGwjvi/V1xhXa+tKAeBpwgfA8xjjrY+vPmo3bWugg/i9O5frU0KDyG80fWBjZlNUllaGGr1ahodjFpGQkIg5QvqPfHPveWiz7dhBYpSYOvDa/bOhRH+H0tIYhYWPgaJmO9ShWplrTqiyR487EK84zHCiFYsZkzzI1YtypWKNEe/q/hSDBYZgA5LVX2WBSCKki5TdnApMdEd1hTHSWlhMQj7027FG8q8DAwZ8TZJBVSsy/8UroUn86diIwL4VhXEkoJyHbtfvxI3TQbgk+/V8TIkMPO9/Ctx9b4eE2bZVZRdTPFbGRIp8KcG3pUg4v8sd5qyQwyDmRUXvS+kUYdGmpZOcKdhNw3yZFFlIaaTTuB/58QEVgIep1YeDm7NG7mMslqpHPz4XzG3RimxnsXxbLLxZVQGXf4esXxUnwIfrSZmYC0KRshv1lA3DmqO/SzHEuYNgTqKSD7dvOqulsBI7aJfeVvtgy6L9JzuG5e7sAGsHWO+1j0DkVr67l4pkcwuvqmjh5UcTgajmEN2Pawioxc4jlVQE8P1NgfXjxwrhZo7vq3uVIloSzXkTITnl2wus6nhxkzo+KnqKV7sUHfzLsXdQE+jExoOrgd2Fmoq9qOtITRPICnekq1opGxHonKnObWCPK7gSk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261021135927099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?SrH7f3r9TBw1UAp1qwstQNDx0LTMNGzPZJKI+mN9rffm7eSCP2oMwcPypGJ7?=
 =?us-ascii?Q?LgE9C1UCkVu6Eo3ASF3g8ybRCuuYG3Qg627SkOODhEEzV2FA1fUJNJhNGrJG?=
 =?us-ascii?Q?Gay9BlnfiCLlQDsmxLGA40nMctyQ7SrMmor85lLUJwJy7TAiCBhT/afN7QYv?=
 =?us-ascii?Q?rsLuNv5Cx+obp0pjrX5hu6hTi3JmZSHMkhlvJ96ToQOZzcfP7+9JLG49e+I/?=
 =?us-ascii?Q?1tmjk1bXo5lxhtMuSFp9/3kEXlN07HZ9GTdCsrnYiai6QbKCTFNsuYk7fXkf?=
 =?us-ascii?Q?Pf09/95ywEqgqtyoHVHLgSkdL8X+VAmGKCd/RSil0EKUaM+LtPWFAv9k1nTj?=
 =?us-ascii?Q?lksaZCWtI/spUeCLmFBQKtkuvAQXac9qNRPKao8POzVrI2mZL7/ZHwsswh2f?=
 =?us-ascii?Q?zBmIbCjwigxnz4rp8o66kZM8zXbKLCTmlQtmpiif7BYMGVkyyYmFTsvE+dI5?=
 =?us-ascii?Q?fZ0rlqAHIV3cvAy+UzBVDP9m1nrDJCo/9DCOqxTYnnmH9HOmpEmteZ6k3dYp?=
 =?us-ascii?Q?GNrmqihiq1PQJR5gan20BJ04kDygemYYFvSDW9tSep0IwFHHlWqQx8neC8TB?=
 =?us-ascii?Q?jiNUNe+OevTAk+ujctlPVBSX/yucZlxHDpnyGmc262SH1puxovCPu16DjuU8?=
 =?us-ascii?Q?yS2FRxyPsjTwRl07LRX3XpGogU6m4cvxUTdCihCb/2ApEgdZjbKiw6kRGzo5?=
 =?us-ascii?Q?yhGRry9vBQ483UX99pKFoa6fcF9MbocSlo4LHa2AN8hgpZuVzKX2CydE9OAo?=
 =?us-ascii?Q?BsaQQcB4YEYStX+RwaBR4EMRmCxHlmwPgfcFkNjFfSXe6LI60FK+gNZpgmXi?=
 =?us-ascii?Q?vBVsy5CFstW2rjiiiSbj329kYveSbKIauwWUteTcHqQLEk9UthG4yFQTiE1X?=
 =?us-ascii?Q?nQuJUsImr6ySmX+E4J/ymLK64RH6tYMCXVVdPElhBPmPVUAnGPgiLgUgaS0/?=
 =?us-ascii?Q?UhSmsDHZOwU08dQMN+xmjokBIlbXk7PAhh9DctdLDw8c6dMrKRHjwmtcM7UQ?=
 =?us-ascii?Q?JY0TG1WU1r1drfKwHUoMbcf7tbnYQkY85CJQTik+FyFMHQNcIcnLL+HxJQU/?=
 =?us-ascii?Q?ooR/WVI++wWRuquz/Z3h3OFvzubLugFTBH4aTsb6l6kiGZ+6YE50+puYM2hN?=
 =?us-ascii?Q?s82JqaACckOm2AmofX8RljbH6K4UlcQRYoDVCkD1B6EvAILpfAQFOXaINtAx?=
 =?us-ascii?Q?BSMbC8Z2JHGKvxTcRm+K2EXxs+cI5vVocg4Lgt0labwL2xKSvGa287CP2/rI?=
 =?us-ascii?Q?ZdPU+U/811oLQns25K8Mp4yEtkRioUKs3N2OfUJ44lNEkDO8cfHLdJRU9L2a?=
 =?us-ascii?Q?2mr/584NEyJBjU31kb5pO/LO6gShUqjmRzUUxZyqK4OFjecrDZEOkgWy/3PL?=
 =?us-ascii?Q?Hxax8kUApu05p8KCIXb6ktEhDGSIeU1GdaXi7kBQrYIqvsr1EUkFxNZfx00I?=
 =?us-ascii?Q?UxKBg6wiuU8XI0BiBhq1KOxE+VerYHOi2R+ZfgNWtmJbZ58ahPpAQ/bTDCv5?=
 =?us-ascii?Q?aI667hHH300EuYKoM7/ZZp/okoXNgHO1bDVJ63HwkzAbR/1wMuVNZ5XVJEYf?=
 =?us-ascii?Q?bQWcBrNzlWTU80reqNG7cZZGDWGYcHjSh7kPUNlTlrZuIwcdK/5/OPglexMM?=
 =?us-ascii?Q?ywUI6jkZRvAjBGaHkYWEUzjtCRsvUHDZ2Mf75Vg1WnnvFeCyyC83/c3Se+In?=
 =?us-ascii?Q?Qgyk1sAoKcyr4c5eDI+nYaWBQWHHOCqXDZtHpSkjsg37DggGcyoIFg1IBdaq?=
 =?us-ascii?Q?OtB9pMfkqg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YpJI4I01yAtLTQyYsddXWS5p7rvGC7D1+QcD9owkpv3ejN5+XCxeBiLCxpgd+jSLjUvVoWfzX0hOcVdzonod8dWmP1LfKpKDDolywkmXktsFnnX+CDUXF8hN75d0jTzS2gM4FvKANUQC2fqsjv1yRknaPH/GmCUSzk4Rxck1IdXJgGD4rJVHT2Ip7WC56DY7aRRDo8qUJDAoKMHHJEjlG0ENW3AcYHUV0QbH4zRYVueSFFcNQjq2hYmeMRLoKWH8ozTKeuVAzkJvBjAsypd9bHBTPlrsTc+QbrbX639ejWvS9XWAACkffj7JZoFR/VbOj5K0r5Az3A3QUu9EgK2HNA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca025735-a23d-443a-1e79-08df6035e22e
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 14:14:25.3552 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8ulnmFPT7/uJsNOdItWU2rO6sKLyvbJZUgwlMbuc4WMvywtoJJSWFJ/EajvA/wyIS0ViRwDFnGKVYjkYgDM1BqSDIUVWpO9kqkAmdIioevU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR11MB607496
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Ivan Fedyunin <ivan.fedyunin@gmail.com>
> Sent: Tuesday, December 22, 2026 7:23 AM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Keller, Jacob E
> <jacob.e.keller@intel.com>; intel-wired-lan@lists.osuosl.org
> Cc: Ruinskiy, Dima <dima.ruinskiy@intel.com>; Lobakin, Aleksander
> <aleksander.lobakin@intel.com>; Fijalkowski, Maciej
> <maciej.fijalkowski@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> David S . Miller <davem@davemloft.net>; Eric Dumazet
> <edumazet@kernel.org>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
> <pabeni@redhat.com>; netdev@vger.kernel.org
> Subject: [PATCH iwl-net] e1000e: add Dell Latitude 5450 to disable K1
> list
>=20
> The I219-LM [8086:550a] in the Dell Latitude 5450 silently drops about
> half of the received packets once the link has been down for ~25 seconds
> and comes back, until the port is reset. Drops of ~2 seconds do not
> trigger it.
>=20
> Packet loss after a 25 second link loss, on 7.2.12:
>=20
>   K1 enabled:   42-64%
>   K1 disabled:  0% (0 of 2500 packets)
>=20
> Disable K1 by default on this system.
>=20
> The problem was diagnosed and tested on the affected laptop with an AI
> assistant (Claude), which also wrote this patch and changelog.
>=20
> Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-
> enable K1 on Meteor Lake")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ivan Fedyunin <ivan.fedyunin@gmail.com>
> ---
> BIOS 1.16.2. When it happens, the link comes back like this:
>=20
>   NIC Link is Up 1000 Mbps Half Duplex, Flow Control: Rx/Tx
>   NIC Link is Down
>   NIC Link is Up 1000 Mbps Full Duplex, Flow Control: None
>=20
> Disabling EEE does not help. Same loss with two link partners (AX88179,
> RTL8153).
>=20
> Built and loaded on 7.2.12: K1 is off by default with the patch and on
> without it.
>=20
>  drivers/net/ethernet/intel/e1000e/netdev.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c
> b/drivers/net/ethernet/intel/e1000e/netdev.c
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -61,6 +61,13 @@
>=20
>  static const struct dmi_system_id disable_k1_list[] =3D {
>  	{
> +		.ident =3D "Dell Latitude 5450",
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Latitude 5450"),
> +		},
> +	},
> +	{
>  		.ident =3D "Dell Pro 16 Plus PB16250",
>  		.matches =3D {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
