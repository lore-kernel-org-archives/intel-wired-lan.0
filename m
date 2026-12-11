Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCFE606A32F
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 21:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ftzDMRf6;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OufQm6+o
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 060AD40B76;
	Fri, 11 Dec 2026 21:46:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k6tS8hTDaSep; Fri, 11 Dec 2026 21:46:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 020AA40BAB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797025564;
	b=hyojh8diNn4K1DYPrvOqG6l/OVa1kNsUKASJ3WoTKaolGcW9zjT8siCMWh/a/Tbn40kI
	 ALbMdkhFc4CL+8S5L1neMSZfJHASVGKSwAjbfI3UnFod0vp/0yfQHQFoo3n41nu2FtZmi
	 2LSHzts+XDCAqxcFFOrTxXvA67ONVGzs4YAjNOYjPK5ywHJNZQJ67jjUv+tN8V7UnD753
	 Xg3RxrqOGB7XW/vrY5Z+HlP+C4jxvigx55JqrMmqiRrSWZvUdPZGpkUQ4sHmFzyIcKNU3
	 N38tW+gNR75ltNFO7HUx9MUX+jm3HzJVrEpNWsFgrklD/LHsTJt4cGf9LecuTlO5SiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025564;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hOqH81NwYrS1+oYLEuOSdoSTWjqJA82G1AmRokjAyb4=;
	b=hLmKyVYu9sQi56huh68WIkj3LIWXlvc9P1BHI49952QkjYyp3TJhTQAbMQWpwdbayeqv
	 TEYfuoDC86YdM24QqgA6u//69MazSd321iEgbgT+4i0He63CDrUYmC5mfRl0efftUm5Wl
	 q58+iJGdhvGgKW4CXwnMKaEr/0K8f4tx2Zsgp9m7+odoxDwbUvvygaoJVF55cCoeiKcC0
	 O4+HrjKbuFdMvtGiO1GJln3xU9gORjGG301r9aHDVYvcxeRGw0Zrdl3sg7x6q1mjIKZdB
	 dWvReQViKMTxFsEcFQAYhgXGzJOyzw/NFcwQcdeFPOn7cyRqImvKuaQt8xCg5ZdQQJA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797025564;
	bh=hOqH81NwYrS1+oYLEuOSdoSTWjqJA82G1AmRokjAyb4=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ftzDMRf6kq9yBEyafyFdSSN8oslq2szQf2UnCM+UYjL3AeRYm9igSWr6207Knspmw
	 AYQwfdD4Yw3e/o2TqcBuM3pVY2Hykz+oHS1ykG7stWVVeG3XMGJ3JALPpXtOHPPCax
	 58k7LKTph0DMqnCBnKGpr3kP1THEc3JYfGeTcoqE20uwh0EbdhlsVF0l0idQarDlb9
	 u3Oz9yOpHPbXVS9eDq96xsMajrVW/Xaq+WrWZ01Yl9cNXhZ3s6uhcEI5QE9afUXKbL
	 ggTCmQIv3tp7MtCpg8xwMXx6kL/A9AfKUmOjF0TDxH7dZOEwBh6OvDAAsYg6kPcfkP
	 A7ZobnkL9mqIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 020AA40BAB;
	Fri, 11 Dec 2026 21:46:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DA0D0F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:46:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CBBD781279
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:46:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ldxHqARd3loC for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 21:46:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B75180618
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=OufQm6+o
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9B75180618
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 21:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797025562; x=1828561562;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=hOqH81NwYrS1+oYLEuOSdoSTWjqJA82G1AmRokjAyb4=;
 b=OufQm6+ozhqDVUprL9J1gvyfmZI0whFEhasVeWQF1O3tj1ab1qCwUm/X
 B3/WVxKzeCDuZVVz52gyl7wV/KWESMB/ego2wkRsFlXtBzYs7ajEMwfkf
 fkoZky+jF8uBOYAdGtm+gEjBwW7XkPeMw/5aWniQ/bGD2e0svJ4TXKWhy
 HHVrL6pBJxYBgMz5Xp01VIqc+cKPsM/6GPH4GGD+fhP36WWrNZd+kC6xY
 8hjxmxzK0C5JsIxg2G2Z6EO1UJZpA1DhW9mosqi9m4ncxQnH4eJ1KTpu7
 5zkguAPN5DSczhC8JnnIKtojjAtQX00e+zdlcULXafs3DMEr8QYxAK2Ic Q==;
X-CSE-ConnectionGUID: nZincoNdTIeMdG6QTOG4gw==
X-CSE-MsgGUID: o32ZIRVNTBW+VAEg7aSLBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5973557"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5973557"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:46:00 -0800
X-CSE-ConnectionGUID: T6dDIYpoQiqt/Gl8UaMSIw==
X-CSE-MsgGUID: VdNAkWSjQI66apH8rX29HA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16380754"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:45:59 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:45:58 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:45:58 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.53) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:45:58 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV8PR11MB8462.namprd11.prod.outlook.com (2603:10b6:408:1e8::12)
 by DM6PR11MB4737.namprd11.prod.outlook.com (2603:10b6:5:2a2::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 21:45:54 +0000
Received: from LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad]) by LV8PR11MB8462.namprd11.prod.outlook.com
 ([fe80::d4d0:afe2:8e94:d1ad%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:45:54 +0000
Message-ID: <84dfd406-c03f-478d-bac4-984ab260e558@intel.com>
Date: Fri, 11 Dec 2026 13:45:50 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 4/4] ice: use a VLAN agnostic multicast promisc
 rule pair for PF VSIs
To: Petr Oros <poros@redhat.com>, <netdev@vger.kernel.org>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Aleksandr
 Loktionov" <aleksandr.loktionov@intel.com>, Simon Horman <horms@kernel.org>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, Grzegorz Nitka
 <grzegorz.nitka@intel.com>, Paul Menzel <pmenzel@molgen.mpg.de>, "Wojciech
 Drewek" <wojciech.drewek@intel.com>, Marcin Szycik
 <marcin.szycik@linux.intel.com>, Martyna Szapar-Mudlaw
 <martyna.szapar-mudlaw@linux.intel.com>, Ivan Vecera <ivecera@redhat.com>,
 Alice Michael <alice.michael@intel.com>, Jesse Brandeburg
 <jbrandeb@kernel.org>, Patryk Holda <patryk.holda@intel.com>, Rinitha S
 <sx.rinitha@intel.com>, Aaron Ma <aaron.ma@canonical.com>,
 <intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>
References: <20261202071642.2527605-1-poros@redhat.com>
 <20261202071642.2527605-5-poros@redhat.com>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <20261202071642.2527605-5-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0064.namprd03.prod.outlook.com
 (2603:10b6:a03:331::9) To LV8PR11MB8462.namprd11.prod.outlook.com
 (2603:10b6:408:1e8::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR11MB8462:EE_|DM6PR11MB4737:EE_
X-MS-Office365-Filtering-Correlation-Id: cd8a6d93-7bda-4635-37bb-08df57d021df
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|7416014|5023799004|4143699003|11063799006|261021121427099003|261021123027099003|261009223027099003|261026121527099003|261022075727099003|261022105027099003|22082099003|18002099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZL3ARbhKPrC52M89B7WMi4bAFbyec12y4Y/5ak2F0HzAX4GehB47yWBMfu3mGkxORabzozRyIKQPbYMZU+XuyMnfhOdVvc4TBkF0faZlN4arf7FzAza92qpkjpbYy/jSCERvgiG92A3xt6xn5HiUAg1z0qTHyicWJjRogf2d4n4lMVg+qfN6kqaQKoIz7LxM7ZyVQWmHdYEAToXCXNNQ/Y+ByZcKu0sbPk3+ixB+K/ImvIe1/owchsw1Ghdrzrgk9Zf9/YcpzIKYu41oTz+89EqcpYBgoKTkYJmSZchXoLN0YSuIuuqiGNfZHZmh7v6nHjZAUPmmrrVnpWi/I8MQCUKf9o5sCFz6UZ+OrCQpdjjxC2TIIn00Hx45+NxE7DToXwMXxleKMGjGT+o4McQKVuPR50Kd2TAHN5rz/f1hreCN+kJ6o77MA9+w9zkApH4fHviln4SbZsa1JhLN9G+g3mDqCXISawLG7I4pM7/mhgl8gtCp/hKm9O7BDpoHrsjyTJRtB0fPwGS/qBBMmVq0xBNFOP6DKJxfWDq1vr0bHqbeW89R0nR/Soi7DV8igFF6CqGQSiTQtqgr3p3ZWnGJ6XYvjg6aampt7knZzU6n9JIl+e7QxtEGSRMVbt85AfvH
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR11MB8462.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(7416014)(5023799004)(4143699003)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(261026121527099003)(261022075727099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZlRUQ200TTNkN3REeTlPc2NHdDN1c3lFUUl1UG5DTG04dkh0d2IrME9Db0xV?=
 =?utf-8?B?RTkxWFRLcStLcnR1bzhCNlVkcUpqRGlPS3NsejM3NVhmdmdKeU96MlI0bmxr?=
 =?utf-8?B?b0h5ZmJqbmJOTkZiN0dpdVpxTm5WVDRMaVdkdGdRTHN6empKZi9lOHRRNGlZ?=
 =?utf-8?B?WHludkg1Nk13SU51NjN2WDgwazIzNlRISHBMdnpvdjhndjJ6QkIrdGdUNGZx?=
 =?utf-8?B?ZENlVkFNdXpyYlV3Z2ZVdXVHOHBpL3lqeFRZRFZxZGgxdmZBbEFCOWRMRWRa?=
 =?utf-8?B?NGNSTVA4V2RLQTAxSi9XemkrR3NrSy84d1EvWHRtQ1hrYXBRWCt6bjNJVlVG?=
 =?utf-8?B?bkgvcnZTd3NySEZvNVZ5ZkhMNGhKWkg0b2FCUnJtUXNQS2g0M0pjc2s1b0gx?=
 =?utf-8?B?aERPOTA2OHZyQ3FLc3oxZmQyV01VNlpuUDAySm5MT05Yelk1NXpjU25Dem9L?=
 =?utf-8?B?NWNLaXFDOGxqWXk1ZVh5eDFDb2xXdmdqRE5keGRxcVRQWHVWeXdpeUZjQXR6?=
 =?utf-8?B?SVhveDF3alBZZ0I5cHN3QXA3R1M5Q0FYcHZGazhCc3UzN1NkYjVabVRzbTBp?=
 =?utf-8?B?NHk3RmIyaFVGVmJyOW5vOEJzV0h5Vm1CaGhsOXhSbk43eHJpNHVncDJKT3dj?=
 =?utf-8?B?ZEFNdkZsNnVMRnE1WUl2RkxtK2YrL2oyaDdaS1ZrUWUvWnpoRmNVR2EyOEtH?=
 =?utf-8?B?R0dvZXJUNEZxRXJCNTYyc0hyT05uSFNyRFNqamtXQlkreDV5OWVOY1Rma0FK?=
 =?utf-8?B?MDVjYVpxOE5YbWtSSVdaVWgzSTZTN0JDd21FR2N3QWtRVXRUcXhsQTF6Qnlu?=
 =?utf-8?B?aHhuR2M1T1c2YXlRclJwYytFOExkckx6VWM0Qy9sSWE3U1JUMmdBUDlGS3Zh?=
 =?utf-8?B?N1VFaXRwbUVXejJDeUdWODAzcUtLcS80d3FQZzJDSW0wUUFYV0d4MUwvRU9S?=
 =?utf-8?B?dDNjRzViWWd5Z2l1N0FWZHBVQ3NRNnBBU042SmNQdjBEQ3VQdTRIUnhEOFhk?=
 =?utf-8?B?L1dBc3VoR3ZpRGtTOERVNmIzKzJqWERwTi9wNytHVm9kOGF3emRWQWE3WWFU?=
 =?utf-8?B?VVk2cHF1WHJPa08yLzVoSGZqR3Fma1U5ZkFnQ1U0MHZpTCt6QWo1UndLak5r?=
 =?utf-8?B?cWxhUmRKdDl4d1VBR2d5dGtrMldoOXdCT1R1NGR4Vld4SjFTV3g3TkpEamt4?=
 =?utf-8?B?bHJ2Z3dKSjFvM09FSmdmVENiTTRIblU4bU5Sd1FQUGVUUzBvWmxzbm8xRGh0?=
 =?utf-8?B?STdOeFdvOE5sblhlV2cyaWo0V29qUUdtS09SVUZEUFpNV2JCZU5xY0xCRzJ4?=
 =?utf-8?B?YlJOajQvR2ovcktFRW5NL3BpVW50Q2FZY0hZRjRSVlcrbGVSSkRXSmE4VjRx?=
 =?utf-8?B?Rk9hazV3TVJkVkhYSzFpQ3ZjanV6TElkUWEvSEpoUUYrOGY1enVkcGVBYjRG?=
 =?utf-8?B?a09lN2phcmcxMUpyejBPT2I5VlVPMXdzZm85WEJkSzdiQ1RvbXl0QldXeTA4?=
 =?utf-8?B?WXJKWHp1SEM2TGFPQ1lHRGdWb3NxL3B3T0dmcDF5c28wRTNIWVBCTFlRQ0k2?=
 =?utf-8?B?TG9CM2M1UGg4bEJaU2dPaEFUWnFvc3M2Nkt3dUNsS2Rsdng1TTcwTmdxcVl5?=
 =?utf-8?B?OVhnYWFBNUVVSTM3RVVRdTJ4ekIwQ3pNU1QyMXJRODc1VDdlWjBDRGE1ZGFP?=
 =?utf-8?B?NWVHalNZc3hNZkJyRHc1VEJqV3dMSHNVdjlFZlZCNkVUcHRNM25jbWVjWTQx?=
 =?utf-8?B?bWc4VlVQaUp1d0FKSEVwZXcybkhtcFVveThkbno4ZEp4eEp6eXd3Z1ljdjB3?=
 =?utf-8?B?Q2Z5elBoMCtqUHlvZzNxek50OGYrVXZJM09kckJVZ0hVV05yU01hNlRiVFJq?=
 =?utf-8?B?UWd5bmMrM3BlQ1ZTSzNJYkt1K0lhc1hrRDNiNUpwRXJWc0gyRXBGOFF6ZzIr?=
 =?utf-8?B?MnVwR21pZ0Q5NVJtZDVuby9GZUFldm9oRFFXbG1idHVlNFJSWmhERytETHQr?=
 =?utf-8?B?dnhxNTYvT0VoNVRxL21VNUVDem8vNmxxZzNmOUhuUk5ZNjlvK3Z3UjB2QTlW?=
 =?utf-8?B?K3A5TGo2M3V1Q3FnTHFWN0xFZGEvMytkL09CRnRWUkQvc2VpeFJRQzhpMTNy?=
 =?utf-8?B?Nmk5Y1M3MDhlbEhCcmZzS2tvUDJTSXNzelhReVlOUkh0WDdCejRhRUdSZ0JW?=
 =?utf-8?B?WWVtWkdSTW13eGtCb3pZWW9OWDEzam5MUXBaNkJyTjhVd0RSMTZvVVRHR3A2?=
 =?utf-8?B?djd5WmFzQWdnMHZ2VzB0bXR1RFYvRDZDeXh5QWNnTGF5bmxtY0tXZlo1aDMw?=
 =?utf-8?B?cWlYTDlCN29VLzUwbDIrTTBkTCtGMksrTnUyUVJhSW9yQXBBbUwvSi9uSGJO?=
 =?utf-8?Q?lPiwhf263k4qhTIs=3D?=
X-Exchange-RoutingPolicyChecked: BB5NCmjW0cKCwYHwvDcF9vK4Oi9Qy6FRh3UMyDLS93tUeUkvgReET8PgjfcR6BURXmJCZC8cSfga3sUW6c0sx6Wxr4ufM6OOmE3/WJIDjQb8mQgk/dLiNiNkU3VL5/5oGUHnN4HwHJZ7urWlhiL2OkQgV7TL9sTAd9E+ZvPJMYiwinr5gmgBkmSc9Vd1hXkVGZuuW6eqBNcQiBWsBbciQLpjhLKAqtkEM4S7MKPiPsM0cezzRAW+toeuB8220JqT9wzEAGMYvi2iCCn/cfLcRPmq+KyWY6a75VE/WLCpN1zejT8Ly2BpmAeqbEfDJ0ueeDmU2qG/Nu7D3XXKIevaiQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: cd8a6d93-7bda-4635-37bb-08df57d021df
X-MS-Exchange-CrossTenant-AuthSource: LV8PR11MB8462.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:45:54.5041 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: miwJqQ9R7W6tGyFpgBx1AYcNxSYnGXemG9DJmS6jvcWb/dThyG7wfLLRlIXh6CFbIM0FEUYhAjgT14UUNXMt/013OHeAZuivWR8zmY8E1wA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4737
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 11:16 PM, Petr Oros wrote:
> An allmulticast or promiscuous PF VSI with VLANs is subscribed to
> multicast with an ICE_SW_LKUP_PROMISC_VLAN rule pair for every VID, and
> each rule takes an entry of the switch lookup table (FLU), which has 32K
> entries for all PFs of the device. A port of a vlan_filtering bridge is
> allmulticast, so a wide trunk (vid 2-4094) over several such ports
> overruns the table. Firmware then rejects Add Switch Rules with ENOSPC,
> the trunk of the last port is only partly installed, and the default VSI
> (DFLT) Rx rule fails to install when a port turns promiscuous:
> 
>   ice 0000:5c:00.1: Failed to set VSI 14 as the default forwarding
>                     VSI, error -5
>   ice 0000:5c:00.1 ens1f1: Error -5 setting default VSI 14 Rx rule
> 
> Subscribe PF VSIs with the VLAN agnostic pair (ICE_SW_LKUP_PROMISC, vid
> 0) only. Drop the per-VID handling from ice_vlan_rx_add_vid() and
> ice_vlan_rx_kill_vid(), and stop clearing the multicast rules in
> ice_eswitch_resync_uplink(), whose queued sync now reconciles them. The
> pair matches multicast on every VLAN. VLAN pruning still limits what it
> delivers to the VLANs of the VSI, and with pruning off, as for the DFLT
> holder, it delivers on every VLAN. The subscription now follows
> IFF_PROMISC and IFF_ALLMULTI in one place, so clearing allmulti no
> longer unsubscribes a promiscuous VSI unless another VSI holds the DFLT
> rule, and a failed DFLT install does not remove it. As before this
> patch, nothing retries a failed promisc step on its own. The service
> task skips a VSI that has only ICE_VSI_PROMISC_CHANGED set, so the retry
> comes with the next filter sync that an rx mode change or the end of a
> switchdev session starts. ice_set_promisc() adds the Rx and the Tx rule
> one at a time, so a rule left by an earlier failure does not keep the
> other one from being added.
> 
> A trusted VF that holds the DFLT rule no longer gets through it the
> multicast on VLANs the PF is not a member of, because the promisc recipe
> has a higher priority than the default one. It keeps what its own
> multicast promisc rules match.
> 
> The overrun was observed on a machine in real use, and the allmulti
> problem was found by the Sashiko review of v4. The overrun reproduces on
> an E810-C (FW 8.1.1, ICE COMMS package 1.3.55.0) without kernel changes:
> 
>   for p in $P0 $P2 $P3; do
>           ip link add br-$p type bridge vlan_filtering 1
>           ip link set br-$p up
>           ip link set $p master br-$p
>           bridge vlan add vid 2-4094 dev $p
>   done
>   ip link set br-$P0 promisc on
> 
> With the per-VID pairs a trunked port took 12292 FLU entries, the third
> bridge vlan add failed part way and the promisc on logged the errors
> above. With this patch a trunked port takes 4104 entries, all three
> trunks fit with 20387 of the 32768 entries free, and the DFLT rule
> installs. The FLU numbers come from a test-only debugfs file that issues
> Get Resource Allocation (AQ 0x0204). Also tested with multicast to
> joined and unjoined groups on member and non-member VLANs, with promisc
> and allmulti changed in every order, with VLANs added and removed while
> allmulticast, with a trusted promiscuous VF, and with the DFLT install
> made to fail by a test-only change. Also tested with a trusted VF in
> allmulticast over its VLANs while the PF was allmulticast, which still
> receives all of its multicast. No kernel selftests cover this.
> 
> Fixes: 1273f89578f2 ("ice: Fix broken IFF_ALLMULTI handling")
> Fixes: 43fbca02c2dd ("ice: fix lost multicast packets in promisc mode")
> Reviewed-by: Ivan Vecera <ivecera@redhat.com>
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v6:
> - No code changes. The message says that nothing retries a failed
>   promisc step on its own and what starts the retry (Sashiko review of
>   v5).
> 
> v6: https://lore.kernel.org/all/20261130132107.1177185-5-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261127085714.1207361-5-poros@redhat.com/
> v4: https://lore.kernel.org/all/20260708125755.706263-2-poros@redhat.com/
> v3: https://lore.kernel.org/all/20260701133601.2118382-2-poros@redhat.com/
> v2: https://lore.kernel.org/all/20260622113428.2565255-2-poros@redhat.com/
> v1: https://lore.kernel.org/all/89efbea9831175e6f57e9fe8557f7a0e48e050b7.1781786935.git.poros@redhat.com/
> ---
Reviewed-by: Jacob Keller <jacob.e.keller@intel.com>
