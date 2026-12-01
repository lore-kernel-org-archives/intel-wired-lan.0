Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF20606A325
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 06:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Yb4GND7U;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gQn+k9It
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6592F60DA9;
	Tue,  1 Dec 2026 06:11:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N-WlhJS54ebR; Tue,  1 Dec 2026 06:11:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7E9BB60DBC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796105507;
	b=mPackcuaVVIa0odkMI3rgZNB94sNmuKbWgjMNhGEWGsPnu9cCnYwZIDTptvhWsrJo4UC
	 EIufvMlsvxBUp+cp+GIbXDEfRpHO6zLlB2UUhBVFuQxGNr9hsqPtLCsZ1WlxXKDasuz1z
	 rfjmnI3U5qiP7CT6ILIYbHJsDDRcX9VYtZTytCIsmAaoEGfljUgrt+e50RuPZdamCAMTS
	 sidChPVBPje0ye0LDlGrgaNjrF26WIJvQQ5GZvioXPBxpScenirAQc/mmsv8ayBzKooGZ
	 Sl+rBskXzbqm3SBH4jO4BWF+QsMkGUl1v1CSWKQv1Bmd6uXJF2iGOVqGwcPc6gB5SiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796105507;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=satYQmKXvYBDYSd0fis03WAtDVo0E83zZ67nU2ITG/8=;
	b=OFOHiRq1pOQ3S0OKN6X0i7pYKNGK+nx8MEqwNIy3+zqbPkfQXR88KEVcMhu8O0406JmQ
	 KXDZ3sIwky7OP7Yr627rUiMsnpacgTJkY+JwsWTwitEiu4jLk4HRidu4orivnNrGRdt2p
	 hoG/0SIgm/hP6Qd797GlDo4a1iMTMh6cf/Et19Oyg5P4y2STTdpy+fU+nes7rzSArj0HU
	 B22dMfqrxKb/17A3JqS9hh0VRDQ34ehXophbal7HeRu+7Fq6Pa18OF7zEbPXIswivvgLI
	 cvHpejHaO/fjmO1+kDYneEr+NMGinHYqvYQmAVhcNTSjGerJIgXlyDUcWV5T/ZpxKJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gQn+k9It;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796105507;
	bh=satYQmKXvYBDYSd0fis03WAtDVo0E83zZ67nU2ITG/8=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Yb4GND7U+DG85LeQws8y9kP2Kis/oHqyIy88k5TN8I8ZfXHbofCrmTyX6T1P4tFyO
	 1yVExgOg73FTxUOxCdSVjHYGQaiIemD/MgwFuyRo2Ikh5J977MBU2l2gOqhwB2xh1+
	 MQ4sSbhHdI7BMhAiRGxrdX9euAQRL7KATcgXlfqgTw+kq3i+aIpfFBVY2Eu588g8lE
	 5TIwHp0Xwusw/kEXaTo904Mm4b2+INkFUzO1afkTDQH8uzDE+zp3eBqb5yex5VF/cS
	 G5RxqtlSXjjZZ1B1Gb+KH1ZyJKzwIPH7WplaEZ9MNwK1Cj8pWQm2SWHz4QXHpEhyhq
	 K4EJJonfBorbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E9BB60DBC;
	Tue,  1 Dec 2026 06:11:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 80345325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 06:11:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 752E760DBC
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 06:11:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v9Awo4YxLZoz for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 06:11:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4772A60DA9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=dima.ruinskiy@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=gQn+k9It
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4772A60DA9
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 06:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796105505; x=1827641505;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=satYQmKXvYBDYSd0fis03WAtDVo0E83zZ67nU2ITG/8=;
 b=gQn+k9It0feyFsbMeQit+Ee2q882HzGDefoSHRr3oo7SCinW9Mk4Z+ZW
 OC6bD2K8WW/MU9KLymPuR7cuhuoKGBNTi6pWwHYSkehgGehnG1krk5iP/
 iLYGJUblJmyptFzdNPQQhEk3PhzgpCeoTUH5ChGVJ55SOfgfIyjQ0MDDm
 thB/CZPrHjK+FTs5U1ddoxZDI0xwHMMKkfgRh/1iOtrzZFZ+zvVT2NMVW
 CSseRYqC8Vuw5Q3uCqLIuHUGn4bCRwGq2RffX/EBfD6sT3BUyCttr4Pxs
 QPOBGuPL45dtFiuF0ORttV4I7ansYLxUB1XsdNVXPspbsSSRXxq5wDhT0 A==;
X-CSE-ConnectionGUID: cl7cQhQMRACwlp9xbv8ubg==
X-CSE-MsgGUID: U6K4pd8FQZa8bXs+t0HQ3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4878964"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4878964"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 22:11:43 -0800
X-CSE-ConnectionGUID: tNITVyk6RWmkorbS5qHxnQ==
X-CSE-MsgGUID: m+Z8TCkyRU+WT8GQ1i5zhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13107404"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 22:11:42 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 22:11:41 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 22:11:41 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.15) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 22:11:41 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by DS0PR11MB7631.namprd11.prod.outlook.com (2603:10b6:8:14e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 06:11:37 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:11:37 +0000
Message-ID: <ac5537dd-2bd4-468a-b36c-2e99e1b710e0@intel.com>
Date: Tue, 1 Dec 2026 08:11:31 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000e: add HP ZBook 8 G2i 14 to disable K1 list
To: Ye Shu <hello@shuye.dev>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
References: <20261123-e1000e-hp-zbook-k1-v1-1-468e3868229f@shuye.dev>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <20261123-e1000e-hp-zbook-k1-v1-1-468e3868229f@shuye.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::12) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|DS0PR11MB7631:EE_
X-MS-Office365-Filtering-Correlation-Id: ff984325-be67-42a6-8383-08df4f71f528
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021135927099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: JVMQESaC+VZsMAOwVBM4TGxvKoQ36MkyQ9kJuaPpm2UcdPQ2+6SngW2B2KF47d8/dXPsOIFdm4Wdw0GD464iuLIEsXQ+Vn7eCIMGvT8b6NL7+MU+0edMC3Wmsp5uRKUL/e7iBxYmHO/OaEZL4nyyKSBm3AinzwPlCKx6Z+m2tUM9rSwDDVYoaDOjymgFywtXsgxilIVXXs1KmhaAgSKtwWyev4Q7vaFCiaQzJVMnk45vRGpAWoGMvP9pr54ArYh27A2lCjbeN/pDMLVfH8zf0QVL/SjGU03gK++BrPuPyuTszFYBVE3Kxueh/7tOwKxC/w2F0Wwv1Gfn1S8FEjAm+6cpeND8y4/Ss4IfzAqGRR4OAI2Be1gVpPY45rs5WrDAyplf+txZXIar5FfbSOLsFwjw1QhINCEb+WMmLTdCAMqM+iOFgmaWHXRARcJl6MDy/z2wwwVpiqjv+qj3FZU7ggTsHRDDMcXh0Thxs68PzBOg1rjTtxQi6m+/YQctYS/jxXgftBGDDNRW5jy+kxwHS14Qa3FtUkyk2qr5pTFHLd+Y8v0LfnWqfrAWm3Uq0rgcC5UlMAQ/znplQRX8gWa3Y8bLj6ldmlImEtDSF4sY9OTqsflUgn+ovHoX8yq0a8DM
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5630.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bUNSandtcFpIVUlEeEQ3OEQxSTRCVnlEWEQ3bEEySDFsSjFNWWJwSFB2Rmgv?=
 =?utf-8?B?dFNXaGNVSnNpUGJrNDc2NTNFbjZFSkE2SXNYak9NcEhmZmJVOStmMGxxK0M0?=
 =?utf-8?B?UjF3ZU1Ba1NIQVppbm1jK0pKWmcza01yV0ZNNWNhYW9NVmlnOEFJQXlVbkVu?=
 =?utf-8?B?L1Y4UHhlSnU5djVHQldvVWNEY0xIK1V4ZHgrN0h5cEo3UXFjeWV3MjZydmxh?=
 =?utf-8?B?RXM0SU9UbGQ2OW5EMFlsZnBMYzJDOW9ObzNHRmF4Y0V0UTEvM1ArQWQ5ZlZy?=
 =?utf-8?B?aStubUh0MW1qRHVlMStMWG0xblpoSi9uSlUxdmlhV2ZSM25nQjd5S1VGSVMw?=
 =?utf-8?B?OFp1KzRmRUFPTEk4S1U5ZnFZQWF0OEJER1U0OTRQanpFdWdQeFZVOHhWL1Fr?=
 =?utf-8?B?eXI4b1pYd0w3cUlkSVFnU3d6ZjYxM3o3TGhHL25OUVlmRnowWHN5dGtxZlhp?=
 =?utf-8?B?MFRhcGRJN1EranFzZ3JEWEh1bTBDNzVUbzdBc1NGRXRoR3E4b2ZUVHhleWhr?=
 =?utf-8?B?R2taRGNYV0hTL014TGJzajhHYk9Vc0djOVJQVW1LelVEdElYVjFRK0lQeFpI?=
 =?utf-8?B?M0lGbFNrSUI5Z3lFbXV3L2liUWtYUjVSZjBSVkkxQ1F4bVVJcHpPNENPNkcv?=
 =?utf-8?B?S01tUGZGTVdMR2hobGRaKzcxdGlmUWJScXNiSkJyR3ZvRERQUlJLa2NEcTAx?=
 =?utf-8?B?NDNEQjVHRGFDa0FoT0RMa3NtcnNCMmVLSGtPVmNYWUtnSkFQVC9tVitXSWdn?=
 =?utf-8?B?bW1aNGdiZjVnZHBOVllqMU1NUTN2V1pKbDU1UGlHNk02RW9jY2hicFZVeUZW?=
 =?utf-8?B?VU85UWl5L3ZXekJMelp1SmJ1M1huQ0l6UWJrSTVqTHJYck41V0VvYkdFMjVX?=
 =?utf-8?B?UzNRcFI0bXRTayt4bkNhd01vN2xXYXAzZ2g4MnZ5TFJzN3VsL0pZK0JmQWJu?=
 =?utf-8?B?cmEycTN4SnQzbVdBNFdObHR3USsrSitlUmxWLzdsYWpSd2dYQzFMaUZ4THQ1?=
 =?utf-8?B?a2VUYzJNMm90MFMvSUY1Qk4wQnFqanVDNm1RQUdzeCsvRlNIYjhhd3J5U2Ns?=
 =?utf-8?B?KzNONnpBTEJDcGJpUkFUYUJ6S01zOVhldWE3UHJqSWMvekJJRzduZFpoTmI3?=
 =?utf-8?B?ZzhmYm9RaVlKcksxMnR5MWNocDhkYkZZYWZsUCs3MlJiUFI2cngvVFd0bmtN?=
 =?utf-8?B?aHcrb2RHTzNzanRwdkNCWGFNV0FlbXh3ekRwOWlnTm5id1ZEM1IxMlpaVUpV?=
 =?utf-8?B?eUFReWlvdEl5dzdtcHI0SGN1Rm9ZN0MxZ0s3b2NTblE5eFJWbXJ3LzdVRlBM?=
 =?utf-8?B?ZVZpMnJlVWltWnpkK2JjYTZPSk1QZzFQVUhRRVdKNmNadkwraDlrVnFhSnVQ?=
 =?utf-8?B?QWZ4T3V0YVBWVE0vb0xIc0Y1N3V5TlJCUlFWUi9FdTlNeXcwTkxWNzVlWEwv?=
 =?utf-8?B?MUtMY2hOWUJuYUdUMkdXOHlLR0Z6R1F6Tlg0YnROYzdjZlhoZk5ibythY1VR?=
 =?utf-8?B?SUsybzVVb0U3NWlDalFMQmExTlFVVzlld3lYL0pxZjFJdDl3SUo3Wng0VmVL?=
 =?utf-8?B?T1FCVEhlUXpRMTZrNXRta04vVWp3ZXMvb0lCVzd0MXNDdWlyT0xpZjlUR3kw?=
 =?utf-8?B?WTBuWm9EcnBSU1FLcU5GelRNYS9oZ3JDUWt1TXhYK3NtbmNzNjJueGxYbUYw?=
 =?utf-8?B?aGh5aGlVcGtTMWQ1M25RNUdQMERlQUd2emw1ZysxT0RUOWpBdlh6WDVCUkps?=
 =?utf-8?B?bDVYSUdTWXF3cE51cXk0Y3pqTlFWRE4zQnhuNktSWkxBSHc1U3FJbVFDNzVH?=
 =?utf-8?B?RVkvNDN1M1Vxd2tQRGxVSnREMjlqRXJVeGNvcnAwTW9tL1ZrVTAydFdKdUJX?=
 =?utf-8?B?QjVoaXVIandXbHpFSm1yNFlSN2FVK1VPMHNZZUphbFJlL3JQNUs3SndlMkM2?=
 =?utf-8?B?WHFqdnRXck5LcUJDOUxUemRPcEo4ckFNLzhOOTZjVE56bm9BRUpKZDZhK3du?=
 =?utf-8?B?S3ZyNGNGR0ljMFNvTUk3dHN2VHBPWDIyclFmZ3RtdGJCYXhBMFdlUFF6WUJw?=
 =?utf-8?B?eXBadG4vaUhnTHgvenQ4cHhjZlhIditWN1RSSlZDVTlpajlnRFcrandEYTFQ?=
 =?utf-8?B?NHpEb2diVzNIVk1FU2NpQmtqeW93OUJnWjFYc3ZwaVdpY3ppR3U0NUtEbFNO?=
 =?utf-8?B?Ym50RkdNWENoZkpNR2hXeUl1UGxCdldrUlFiS0NGS1NxN1BMa1BQMWNSZ1FY?=
 =?utf-8?B?S09rYlNPbUtUMkVicG56M0Q1Z2I4M3JHRHdxdjA5cFpNaGVIOHRnZzdxMUVV?=
 =?utf-8?B?ZElvSCtJenNvcG5wS2ZQT1VtTzhaV0QvT1RmZ09MalRxK2FiRXpIZz09?=
X-Exchange-RoutingPolicyChecked: VCl+7u8jT+T8wlJBHfw30G1OodLqYk65CmsYe255W4C+UyQg09bdj+xeG6R9+ftTf77EboTIGtts8CtlVBMMlsNqaDGEVVR9eNjtPdQ2rzNrMXZvF/4iTjYypLeYaCgsQLIicgJdu/dh8LdGoUa3xd7UPDRx1SAx8d2kRpsd3a4CXdqPDecFCytZffiHuRdfnM/Rtv7OSpMcXog8qPxeJEVWp7ECvD2s8ePu615MJN90HyleNqrBriJmZ21x3ZD7h9SJynzb/296Wy1X0R+KkaUdiVYeJn87mqAUxYWhGyTQEEl3MrNMmUl4EDgBZviLRjuvBCy9wFeGs9khu1ictg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ff984325-be67-42a6-8383-08df4f71f528
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:11:37.6441 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dfrO9SJyHn52qA/wadG2p4mYDwXwsTA0RsqyMLh3P6uw1F+PiCCen/bWY1BPdviR1neTcdI7guMUxYxvcoTRrA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7631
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23/11/2026 10:02, Ye Shu wrote:
> On the HP ZBook 8 G2i 14 (Panther Lake, Intel I219 NIC [8086:57b3]),
> enabling K1 causes intermittent failures to enter S0ix during s2idle,
> despite CPU reaching package C10.
> 
> Failed suspend reports:
>      intel_pmc_core INT33A1:00: CPU did not enter SLP_S0!!!
> 
> Disabling K1 through the ethtool private flag restores reliable S0ix
> entry:
>      sudo ethtool --set-priv-flags eno1 disable-k1 on
> 
> An A/B/A test within a single boot, using 120-second suspend cycles,
> demonstrates the effectiveness:
>      disable-k1 on:   6/6 successful (~116-119 s in S0ix)
>      disable-k1 off:  1/4 successful (118, 0, 0, 0 s in S0ix)
>      disable-k1 on:   4/4 successful (~115-119 s in S0ix)
> 
> This fix adds a DMI-specific exception to disable K1 by default on the
> system.
> 
> Chia-Lin Kao reported a similar failure on a Dell system with the
> same NIC device ID.
> 
> Cc: stable@vger.kernel.org
> Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
> Link: https://lore.kernel.org/r/c4801ff7-7ff6-457e-b0a5-c2e633d35c59@shuye.dev
> Signed-off-by: Ye Shu <hello@shuye.dev>
> ---
>   drivers/net/ethernet/intel/e1000e/netdev.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index 6f85dab5c..060a9bcdf 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -74,6 +74,14 @@ static const struct dmi_system_id disable_k1_list[] = {
>   			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad P14s Gen 5"),
>   		},
>   	},
> +	{
> +		.ident = "HP ZBook 8 G2i 14",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
> +			DMI_MATCH(DMI_PRODUCT_NAME,
> +				  "HP ZBook 8 G2i 14 inch Mobile Workstation PC"),
> +		},
> +	},
>   	{}
>   };
>   
> 
> ---
> base-commit: af6737b9066832a2017c281159950ba92385ce00
> change-id: 20261122-e1000e-hp-zbook-k1-4e73304a8974
> 
> Best regards,

Hi Ye Shu, AceLan,
As I mentioned in the other thread, we are investigating this particular 
issue.

In the meantime, please add this product ID to AceLan's existing patch 
which already covers a variety of systems experiencing similar symptoms:

https://lore.kernel.org/intel-wired-lan/aweXIb8RzSVHmTwT@acelan-Precision-5480/T/#u

This way, if we decide to accept it, temporarily or not, all affected 
devices can be covered with a single patch.

--Dima

