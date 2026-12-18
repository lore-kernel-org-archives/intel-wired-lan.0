Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F691606A336
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 12:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=NQTPJzeS;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UJhaW6hZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1FFE9607D4;
	Fri, 18 Dec 2026 12:06:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9WfYprRnF2_W; Fri, 18 Dec 2026 12:06:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 600A160B7C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797595608;
	b=MkRM3U+MV/GUNrjqFGZZm1mQ85hPsmUv7VWPr/tZNvAVCvpZ5f+H35A+EK+r/LBDCb8H
	 UsFDJUeM04Smh6ynReOyIMnREY3eZP6ARj15sSSmFTgZAUEywVM7yX/3dR5PfMSIG7icZ
	 TRYP7X0KmKfBWEsZSHgB3Bojt1+vysfGZJBT8jhs10bbRqj3gojzzGNPdYu9umtS3jm+5
	 jlb1HTrZnjdoVnp4FLdrIjfD1vTrwnt9DSCdy4E2wTXBYjHFvLxfSkn07WXgzg1aJ++6B
	 mBJ/Cqtu5xEIXYtUBX5ERpPRFGC2czLGXYn85oxPGm877x+B3xcxSftRzw9wDf2zHTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797595608;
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
	bh=C3YKYxb4z8dr3OShavd/3EBRb6cz0L3H75LTOiCIdnk=;
	b=h2QCSkNYkYaMpKoYHr60ZF6cD1qY0XweyvUpe4HvClk/JIR34bYYiIBEOUL3M1N5K17n
	 7apDqruzD7PajI9K8W5u/vuQg9wiz+JNkWfjlxVA2n+Tb0q/tG/aeVTSxzno5G0YkN6LG
	 CEivoav/OKdepKoZ9Gi5rascRL2ioLGv4aiZ5QH2t1k+qMadQo2IsleVBzcupvQPbD1tu
	 1p0XInN/DZitul+9LO35cX1NqnGLqkFWTgZYp6n4slDjLBEYw5W2dBruIdfQRRUFkfW0N
	 1NMwP5gefxp7lX3kjbVBe3InlMaahhGoFhFY5cyt1p+4b7iQJiaDn3N7ov0bKkDTEfA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797595608;
	bh=C3YKYxb4z8dr3OShavd/3EBRb6cz0L3H75LTOiCIdnk=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NQTPJzeS2UMLkX3eZWEN9b7ZBUkD6KaFuLFke7ktMcoWXR0ObsG+8MIXC1CqWTKQ0
	 uOzRVCi596bu6IEFUjo7ElSCJ7OmyPMVydk/dPGyvYJSrOLwyQgTPGYd2uvkUcEhOl
	 5o8/NN4SKsUMT1pOrAFUBbCV8FScw0AzlLfADxi+EOPl46dP4IxcctgTZm8P365pvS
	 6klAB/aZo/7BqUZbICHQ2/DVnlXtMqxtNltLZwGWTScyd7XY7fvg2eChreuCISmloz
	 Yaj7GHsMp3lFCCKO0PzTKZtu4hEocjac7xbviomEBf4uPJOgZ67q0znDAX557Ryqt0
	 lpN/UHC4bU2IQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 600A160B7C;
	Fri, 18 Dec 2026 12:06:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BFAEF364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:06:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B1C888124D
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:06:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l-k3KLkxy4yk for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 12:06:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D69AE81221
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.14;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=UJhaW6hZ
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D69AE81221
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797595606; x=1829131606;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=C3YKYxb4z8dr3OShavd/3EBRb6cz0L3H75LTOiCIdnk=;
 b=UJhaW6hZDIixMiVFyhP1T6uC5jcjlYAzLIdNll9auadflZBUUc5/1VAC
 HPWNAbLjFmQL1mJkjPPx0nwkIJ0YGg1AuBU1MHLOW+g4Y+7r7b8u0BpST
 GvX3G6F0a8MTP90srAEOo7B6BjHbUgJ+PUE4dt7rnGuQ9bxZJ0WKxpsOT
 jXOX1LQx1L0zAzWnUuv0MehC/CtqkBpI5amsucLhm9qik7Slpsz7NoC3t
 f2WfEbjxNuRdQTaFQi7xESqHR8rE+yoxurMbhMx2gT0ocd0vIBqe+64dj
 pAq+iJO96HUOuljCptg+J+c2XPmKC7n3YdUhnMjg6+AGwDsJC4lgUH/FC A==;
X-CSE-ConnectionGUID: hCEcBqWvTjSMxzxAYjnWsw==
X-CSE-MsgGUID: W6BfHPXIRNODmJQDyJpBaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6725074"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6725074"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:06:45 -0800
X-CSE-ConnectionGUID: eSQ4b33AQR+8g6e+dyAusw==
X-CSE-MsgGUID: hyw19SG2TCuXw36zljs4oQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18746363"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:06:45 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:06:44 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 04:06:44 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:06:43 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by CY5PR11MB6185.namprd11.prod.outlook.com
 (2603:10b6:930:27::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 12:06:40 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:06:40 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Graeme Smecher <gsmecher@t0.technology>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "bpf@vger.kernel.org"
 <bpf@vger.kernel.org>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, "Keller, Jacob E"
 <jacob.e.keller@intel.com>, "Lobakin, Aleksander"
 <aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, Michal Kubiak <michal.kubiak@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev
 <sdf@fomichev.me>
Subject: RE: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
Thread-Topic: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
Thread-Index: AQHdjld1zskqQAGiB0m+05riSqhA4Ldis8KQ
Date: Fri, 18 Dec 2026 12:06:40 +0000
Message-ID: <CH3PR11MB5668959A071DB10264BC5B2EAFE55C2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261217184937.29985-2-gsmecher@t0.technology>
In-Reply-To: <20261217184937.29985-2-gsmecher@t0.technology>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|CY5PR11MB6185:EE_
x-ms-office365-filtering-correlation-id: 8b4475d0-fa19-43fe-9e1a-08df5cff5ff1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|261026140227099003|261028144727099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261021135927099003|56012099006|11063799006;
x-microsoft-antispam-message-info: CgWClyFF6z/pCfeG/yDUw4TDI+HH+xcdstEDRn9M1AP7Eq3/umdBChqQGxLZjEbOWiUGoa0L6wRmnkc0oRI3frnpF3zY6iEWLEcS0wseWH/7QCWXrTuhKhnXBc1FM2kxj7yUpVUQgtLl0axSvQSJ5ceqVPKEjsrs4px0I5sXuwy4BEc02nfqYsMOr/bttUMFczbvnVh0dK6cZuY+V2F2Qb0kUGgUFr7i05eR7YNbJlg8QLS2OvjvoJ7IxaCfgZjb4wy6u9VhytATfLgwiKOGKKxxLkOBYxFUIeSC8YKB8FYuFrmVMDOYu4/HVk0SuNv4dv7DWjwP41Kj26obvU4UldOkxwe+q4K52bWNWaX/euveWhKkA1OWc3kxedtdi8gCNIi/ZZvPz85k1iQaCi+I7o02ZWTxUpQFiCjDJijkrpaEi8DiWx6ht4gfJdu07exF1FSBJMtiT081fj8Ju4TdFblCxldSNqdtBkmml7L5eESaNghJ6ptL1wGl8kBhydBE43v8QoCZ6ExBntac8zOiMGyAdSAc33GA6WFDD02lCWH3AmOTZemQNLLGpmWYdXtybQ4nkq1gbbq+TnNjQFRqT/nf/xPQAglV7am0dU0kRCrlHYEYCG9nqJcaMlx2e7UbJt1Y00P+plbbkUZ+0qc+nf+FIkLUkephkNEFErJ5Jk/wFxgJj1omCbnIhzc5vjHbJ+oep7Xe4EaK5jiRtR+hTPaCllX7R0qUm1UDJNYTEUg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261021135927099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?aIb9oARbtOkmoMfEaEOijUhk7/L3kBlAoIWtOuqqXXU7a+W6zsBHcFgpY7vi?=
 =?us-ascii?Q?0FFd0tKqIJIAGtJqhVWMSgaYjDWDeLYm209umeFBYqeja9osJGmilu6KZ+aX?=
 =?us-ascii?Q?gA8B66cvmCJvCrH7SH4IO9jWi2EyzVvVBP4RBNydp315K9vyp2GqCuvYPU2z?=
 =?us-ascii?Q?02WQVb6rNFOt4L5JBAA23HGSoV3ljCo0XxqnDsHiBkitNS/tOprtVdR20AO0?=
 =?us-ascii?Q?HdLrkEUZVjJgvCvavJuN/cmqg7g1cZF1FIXQb+L50n1Oztol/9wkVTlVoo0X?=
 =?us-ascii?Q?JFF4kH2P9ELh0CHgDScM+E/ZYdePM3dkQGwc/8hlRlb+WF6SRXLs4IFiaAkf?=
 =?us-ascii?Q?swoCNTsNhR4lKce8TqGrVBDdYa0crB8C4NIa7zYcnNSycie63QYz1mv/COW3?=
 =?us-ascii?Q?yBPmhq9RO0O94i0elhdsbSh37Gaz/rwtTs4CuGtYjSlEhxuIRdTgwIFecAoE?=
 =?us-ascii?Q?Evj3ajjONI/OCslrlHKDurkXqQneQTaWZC5jsLdZWXusmsU7fXSOv77peeKK?=
 =?us-ascii?Q?cHxt0Ew4vl0pXq8O07DGA+eCoJoMruEFXo5AuSa95WqMMGXyZsF6+Svs8hG2?=
 =?us-ascii?Q?W4RDAwUWayCsPDM3KWQ7agNc186RHePt/IqLGwyU6+DYQCT5zgPWhPnd88Rm?=
 =?us-ascii?Q?yL87JLWbjdqHXyUlvDuTKVckVjVL9EeoTx0hQxDJ9xvrd5lcVDzcnpnc75Nt?=
 =?us-ascii?Q?astc2JpugvWedCe3UJ0zkD51YFzwlS1/HFcPrW0Qw1/3ViX1giSIlfLvkCvI?=
 =?us-ascii?Q?uL4rhqm6kHUv1V4hnXP6lg3Nm1okGfut8HjKkqTg2YM0cnHzXyx140kPYmUd?=
 =?us-ascii?Q?WVnoTKNiF4WT7Is1d8iVMXtMqYxw+/uN86gJmxzttvKtbHzA4cYbPgpv0z7G?=
 =?us-ascii?Q?+7Z/B8I6KWLSmTfmBANDjE53GPhv79JbfmCCQ7pBlx8Rl5hKoFlh1eUtjEml?=
 =?us-ascii?Q?LZNOju7K0UJAhVIKmwOu5uPKsOTbygO0SdL9poeUhSsK8YZxOkpsLg8xDtCL?=
 =?us-ascii?Q?jEg6FTAdPOXs96esOdaUCBFOVY9Ef1CwjPbtOl+1e5lGSpAKBpm0u3CY8UJs?=
 =?us-ascii?Q?4w0gI6HHW6JQIF7Idxaeb1Xwr2ZlVeNrX5kUzjeu+HebG9ngYAd3oY0M7J7h?=
 =?us-ascii?Q?zVPtdfZGRzOqjmHZ8bTfj5c58OoOEaaz8EmIS9U6GTDrkGsggGWmxeL6qMDZ?=
 =?us-ascii?Q?dy4V8fvGgoYFAqN9otHO8CcXJTjze3wkCljkQyEziFcsvPPfzZFMQtXLyvSq?=
 =?us-ascii?Q?PDfnc4XZteWujnilICDVyaAadi/IDLsTdmnG/hetSdU5q898/P02gFLQd3IP?=
 =?us-ascii?Q?kzr4bc7thVK8LddKXaWueTElk3H5m2It1OYiSSc/gxD2zDt7M1joDi/gzMi4?=
 =?us-ascii?Q?YfRoPEV29DeaHsWEAc5HolZXZrORkJDw2qPtcJrjHG+zpdc1TRuxEYerWbyG?=
 =?us-ascii?Q?zhvmnsMkPVF5vfQmUx9yBGQgcXSloRNls2D7DKJVJ/3tA6p/Ar/tKn4icY8T?=
 =?us-ascii?Q?M5qjNiz+54XFh4nD30nqWnl3y0e2C5c1wxISLiPMmYdRzowqUQOkUXvYGilN?=
 =?us-ascii?Q?/8UdfXGzHu5r5HdA5+ajhzkyeSbnBAB88Jj7LJuCrHmp6RtJK0gF7DnvtO+h?=
 =?us-ascii?Q?HadeyTgHtVkSGf5sWUzJfss5LQP7+GRd8VMtMxLtDZ2vyM94jxJbp+MGkGa6?=
 =?us-ascii?Q?FFavRIO8Wk/qwzUwXDHLCQL9/OhLNxh3tF0gOQz0i1dbFDGlMsO8obCTiTXA?=
 =?us-ascii?Q?5H7Fkt0ywrjhYzgmgXT0DHojXvfYBKU=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: HS6lXWBLlPGgS3Xf6S6xfy6LwMju9f8fStcjaXUA9mT8cWS3WHgi4X4t/yUmCaqfj+jPe1mppbW+ct3DWOh7ihZlvusRxxoHClzx8Qeye+oY/LxGhISoLQABn59eyuvSsotHcHcz/eaSTtcLuvXJ811hMwGmye7jlvjqQugHQhqFtdVCSbOyW7BOKcbMS4ESGgc0tKxqs41+sWmlGRPoakGYZjA6fGXbT8vaSCUx0+xJImcS/dgq84JRxiC6tBYq+99BHpUn4VNYaGiZd/NiOSKFK3NSWsuwXgagepKhCunFCpDN2RLNnui8Jo2R8dYDU9RWe/rwu6KXvdckjekF4w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b4475d0-fa19-43fe-9e1a-08df5cff5ff1
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 12:06:40.5266 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /sBhByj0uMiPbJ3ov42TI4EIbETwLJPVssugfICuC4IO8vyP0mJ+5Fj5vffqsS9u4+sg1nhSzZ8bYK+CJ7Goc15d/6mvvaqzzNVOr3YZikE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6185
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Graeme Smecher <gsmecher@t0.technology>
> Sent: Thursday, December 17, 2026 7:50 PM
> To: intel-wired-lan@lists.osuosl.org
> Cc: netdev@vger.kernel.org; bpf@vger.kernel.org; Nguyen, Anthony L
> <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Keller, Jacob E
> <jacob.e.keller@intel.com>; Lobakin, Aleksander
> <aleksander.lobakin@intel.com>; Fijalkowski, Maciej
> <maciej.fijalkowski@intel.com>; Michal Kubiak <michal.kubiak@intel.com>;
> Andrew Lunn <andrew+netdev@lunn.ch>; David S. Miller
> <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>; Jakub
> Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>; Alexei
> Starovoitov <ast@kernel.org>; Daniel Borkmann <daniel@iogearbox.net>;
> Jesper Dangaard Brouer <hawk@kernel.org>; John Fastabend
> <john.fastabend@gmail.com>; Stanislav Fomichev <sdf@fomichev.me>
> Subject: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
>=20
> Since the commit below, rx_buf_len is not set for a ring with an XSK
> pool, and the NIC uses the value left by the page pool: 3712 bytes
> instead of
> 3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
> for the shared info. Before commit 4c75f44bd87d ("xsk: Keep the shared
> info of zero-copy buffers in kernel memory"), xsk_buff_add_frag()
> overwrites packet data there.
>=20
> With smaller chunks or with UMEM headroom, the NIC can also write past
> the end of the chunk.
>=20
> Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
> bytes of UMEM headroom.
>=20
> Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
> Cc: stable@vger.kernel.org
> Reported-by: Alexei Starovoitov <ast@kernel.org>
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
> AI assisted (Opus 5.5).
>=20
> Independent of my other AF_XDP fixes, can be applied in any order.
>=20
>  drivers/net/ethernet/intel/ice/ice_base.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_base.c
> b/drivers/net/ethernet/intel/ice/ice_base.c
> index 3c44e112acf9..d4cf021e0fa2 100644
> --- a/drivers/net/ethernet/intel/ice/ice_base.c
> +++ b/drivers/net/ethernet/intel/ice/ice_base.c
> @@ -673,6 +673,9 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
>  		if (ring->xsk_pool) {
>  			u32 frag_size =3D
>  				xsk_pool_get_rx_frag_step(ring->xsk_pool);
> +
> +			ring->rx_buf_len =3D
> +				xsk_pool_get_rx_frame_size(ring->xsk_pool);
>  			err =3D __xdp_rxq_info_reg(&ring->xdp_rxq, ring-
> >netdev,
>  						 ring->q_index,
>  						 ring->q_vector-
> >napi.napi_id,
>=20
> base-commit: 484e57d2728ce26614e362891e2567e84245eab3
> --
> 2.47.3

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
