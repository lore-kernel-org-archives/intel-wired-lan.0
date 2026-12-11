Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24A5606A327
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 22:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hFegYMR9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G9JHDXcn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A74F40C5C;
	Fri, 11 Dec 2026 22:05:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O4_nXsh0ii4J; Fri, 11 Dec 2026 22:05:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E4F0740C64
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797026733;
	b=IPoaf7QsBuebvLeqltWJ5LDKYCsn9NerMqopLo1bxGgJnf+Np7QVqhCf285mcqUx7G3A
	 BZIx2FcrmNhj/4U3Wk/2TOgYR5GQcgPsTQfpVigUU1Ud7g5N+eGNIx4VHx+PC67+DhLjc
	 hMOdW1iD5Iy6oHqp464ZciSiI16/Zn2XXmGnHIsiGkejIY5h0rU9XQlzb5enBo9bzH80S
	 9r7tEi0IiG1NJlELRfJeE2dN2eBjtIvrid8megkPNQDqs5X0T7D27uhnGhOInrzsXuxY7
	 oE8xkEZeV3wYa3KHTS2be+DcP6qp+G8/WoFQyzPTKhbX6rIF506M79FFr/G+iiQwhyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026733;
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
	bh=XVKH62RxPuQXo2/Q5Mtj8KgVg5qFDqlYwkiAIIPyYN8=;
	b=fQ0GI2lmBeTpKt2OXgcIoxJ89VORP5III68jr1SVW3sRv+stlVocJnK8uST4Nb7LO1XC
	 S47fa6vWRkMk1hd8Bi+skzklhRI9s3GxQYzodnla9NIV8TJudo0BkIYL1/0LIsEnOge/8
	 gDlO+UNFJ/tm00LU7Zp6ylm+rwM3p+F8vaR8MZ/cavjlw60cLaUNWqxNOs6Ri0QdGIZ61
	 P281jal6ggXKG/lBjM4XKFKUDRLo7+nbCuqlrVcDrNTMeeV7ok69vvjH2iBUjJXUAJVw6
	 ZA2r5iQvCRCqbZraHcjOgiV4pz5VRFwTIaAO/0cJ7NTyTxJPunEOliCvNYGvXaXd4/A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797026732;
	bh=XVKH62RxPuQXo2/Q5Mtj8KgVg5qFDqlYwkiAIIPyYN8=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hFegYMR9ZiQL5/jwUSFCy9eBGV2S2mAopAEfrtzY3GMFpDPVvraO5vUh3F6GhznU8
	 Fj+H+vyxTfSJfTlb+TgXiod6SRZFPV8Y/nOxJoHgl3dOZ6SXjlpIznvCGWVtxQPDrp
	 SRKak3uSG7NaIDmJguNq6vpOzuNZzYg0aH1OCOf/9oW7nGtQ7sepzlTdbivEcaZQMW
	 cE9J2mZ+ninb5t7+ahFq1c3sSmQyXnTco0vYUc9nbHPQisWs5gZWT1lNHIbdG5nChu
	 S+7opGISi/gmsNKjLbuYJPkV+gcjCf7FkQ2nRp2O5gbdwXjtjCodhIx1TP0hAPqbI3
	 lKOiSdsKPl1Nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E4F0740C64;
	Fri, 11 Dec 2026 22:05:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CD7C372
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:05:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7ED57812C9
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:05:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JjZOzli61wgW for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 22:05:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D071581255
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.18;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=G9JHDXcn
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D071581255
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797026731; x=1828562731;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XVKH62RxPuQXo2/Q5Mtj8KgVg5qFDqlYwkiAIIPyYN8=;
 b=G9JHDXcnXrmeLOK1kz1+JZRsCpduak9sY3BaIDVOkIUdRDvh901N6kkX
 NzKmFmYqPzdlBImViPec2f5BLIZ7hotY+0MYZ7t1YGrwhO4o4IoWG6o2t
 gpAL6i9IIjxBKcQPr2LoHUC0rF9AGORNcaZkrnon1NDYn6gNHR1eRThqh
 N3t4EQMHi7e/L1MYghAtkR8pT7Ub21bCWBCaYyVNpUMLcbMZYCE98JZxX
 b3UxW54b6WmvDCIuPdVfcOhtIviS4++XDxVH6rI0jZcMUXyyiWDMjnLOA
 CGQ40o0W+BTN4QTY+5WhxvYXnIJGzgbI2NK5iOZS4NB2s1tx8/hpSNlPy A==;
X-CSE-ConnectionGUID: OsnrJ2UOSvekhzsn4xBXRg==
X-CSE-MsgGUID: 0JCgyIECTVWRsvjD5xUPKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6053225"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6053225"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:05:29 -0800
X-CSE-ConnectionGUID: 1gRi1yA9RUiXXMkFCpBBtg==
X-CSE-MsgGUID: VRjwnbBDQxCP1zjqgaLPeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15777603"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:05:29 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:05:28 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:05:28 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.18) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:05:27 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by DS0PR11MB6495.namprd11.prod.outlook.com (2603:10b6:8:c1::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:05:21 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:05:21 +0000
Message-ID: <4b925f1c-484c-434e-aaeb-dce328f3a21b@intel.com>
Date: Fri, 11 Dec 2026 14:05:17 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 0/4] ice: fix DFLT Rx rule handling for promisc and
 switchdev
To: Jacob Keller <jacob.e.keller@intel.com>, Petr Oros <poros@redhat.com>,
 <netdev@vger.kernel.org>
CC: Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>, Michal Swiatkowski
 <michal.swiatkowski@linux.intel.com>, Grzegorz Nitka
 <grzegorz.nitka@intel.com>, Paul Menzel <pmenzel@molgen.mpg.de>, "Wojciech
 Drewek" <wojciech.drewek@intel.com>, Marcin Szycik
 <marcin.szycik@linux.intel.com>, Martyna Szapar-Mudlaw
 <martyna.szapar-mudlaw@linux.intel.com>, Ivan Vecera <ivecera@redhat.com>,
 Alice Michael <alice.michael@intel.com>, Jesse Brandeburg
 <jbrandeb@kernel.org>, Patryk Holda <patryk.holda@intel.com>, Rinitha S
 <sx.rinitha@intel.com>, Aaron Ma <aaron.ma@canonical.com>,
 <intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>
References: <20261202071642.2527605-1-poros@redhat.com>
 <3891eada-4970-4494-a1c5-9097559e6f86@intel.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <3891eada-4970-4494-a1c5-9097559e6f86@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0150.namprd03.prod.outlook.com
 (2603:10b6:303:8c::35) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|DS0PR11MB6495:EE_
X-MS-Office365-Filtering-Correlation-Id: b55f26e0-7bf9-4e43-8a51-08df57d2d970
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: HePl8Zwyn82w9uzw9SkoVOmgknBDvwVn2oJuAhwdNAVAaM6X5vC7klsvucx/tU9oQVN9VBSSaKt4vUSMAj+aVDZRs44mqK83p9lqX2NfTyxAz3DO2BT16XK8BLPBcX3VRl2CXnPjkuAx0m0ZoulWz9NTv4EA/q8ggPfAFn2ydniJSnL0yaQfY6+dagLWJHFi9oNVd1aBohTqrIB9hGdv/Pnt1VwQNU8PYidjFtnXpSyHdg20q5UTJHgW+TYttU+XIdNdmBoQ0t6s4Of2kSb4RuptVvW4tzpqfjpujmwWP6S6QFTOMxT9/DaiaRZS+wN1cj5AcRxl7CIGCVTfDOwOnOvvknoyU7fTjj7q2y6UbavKhAwYYHxx244QZhrVn8YJCwyiNdSS1V+UidaXgvKtzg7Kcu9AVCvt2/yBrNccn0WhfkC78vAMnEGkpq4ceNRzQR5uUIJfUNLJoBUoq7Uffp205j/w/fddKQNcDS4rZYfdoHv4M4hVcC3tTbTirpgHWnNzgns33/sDMGRU3KcxiUxzZLJIu/XLr//Ny3MVpxRn9+Qi76szOwP0CbhzGMnHA9n6F0oNiW9NdrKwAzPY0QlPIo4BNANV6jyc5lUD7yAL7fkB56bUJJVzTB74lhpfkdpqYEe4WhVyndVJT4MFOEDbEkWmfbHHJPeFx0oxkqo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SkVWYWpjWm1pY0I2NkpRb3Y5SzVJQTRNTjF5UHdGYWI3YkMySzJNVXhOeDho?=
 =?utf-8?B?ZGduS0pidDhPbFBKNVk2Q3VEcmI1cHJtRURhUjcxSk1EWWFiUEZVSGtJNXh2?=
 =?utf-8?B?a094cVl2R3h2SEFhU0dESmJWRW9xNGQwMFpkY0tNWm9iZjJraXNIb0VIL1ZK?=
 =?utf-8?B?WGhkVGZmK21LOFFURHVJQ3FFNVJ4ZWdSQVR4NE0vZVBXOW5sc2VqYXU1NVNO?=
 =?utf-8?B?TCtpWm1ERGR0M3MzL1pwWmdlMHp5NWE0TmdBNFo4UkVTQ1JjNkFqWXoxeFRE?=
 =?utf-8?B?eFpUQnhRdERBWElVN0VXcGh0eFNiZjQ5NTV2REludWhSMUxMMEJhWDVFVG9E?=
 =?utf-8?B?TXhrTkpuS1VVR1FyTEt6NGM1K01YT0FPR0JIckdMZHBwam5oTktlbEpOZUtE?=
 =?utf-8?B?UWRXOVI1U2tVNlNGSXVvLzBRQ25nV0o5bFZjbG1nWHJnK1N3VThTVGExcEVM?=
 =?utf-8?B?eXJoYURUNTdhRWJLS1U1UjhWOXlnN3k4MCs4VHhseTVlVGpnOU9qTnkxVUdH?=
 =?utf-8?B?K0dTVVI2clpKWnZ6WjJac2lQTjBtODVYaGFVUHJUREx1THNoOUNCd3dyVU9N?=
 =?utf-8?B?SHJZaW9WcTd3TjNQUTNQamVsYnkzcUNaVnFzNnV3ZHMyVmMxWDNDYnFXczJT?=
 =?utf-8?B?VVF5NGp4eWZPdVhwMUV4eVRUaENjZWpWQUlhWlpQSzJRdmJGRnE5UUQzdzhV?=
 =?utf-8?B?cmdSWXhuYTBpQ0tUNHl0ek85Z1RrRE5tMVR0V3NGdDBWYzVJUEpqcXZTVHFp?=
 =?utf-8?B?NSt3UEZQSk9XSWVtTW9KUHV5SzliVThyeW01cE5vV3M0V1NaK2JYbTlDRWhE?=
 =?utf-8?B?SVFlcHcxSk9sSVNMUUpOMWR2VHZhaVNGQWFOcEhZMHhUQWxpUVVKeGpBekdk?=
 =?utf-8?B?NzM3MUNzOE8rMWZrYTU4ZTk4TzZEL3ExY3lMY2Z1cmxwcURlQmp3Q3ZQaDlR?=
 =?utf-8?B?aGRsTnRTL21lK2NpWGFYMXpmYTlNK3JGbHRBM0pxdytxWVM1TVJjeXJYL2JF?=
 =?utf-8?B?OG5hNThvVURRdEZiVDdVVmdmT0FwM01oZFJiMHRGTXNJZVFHSi8vdWlNOGd0?=
 =?utf-8?B?aVQ2dWRPSGx4TnR6Ym1MaFhGOXpqTGxKUmZyclhPSDQrYk92ZHpHRjNDZGlV?=
 =?utf-8?B?SEJTNUtITDl4aFM4NUJHWnVRZHEvRTIydHZBY1lNY3FTK0gwdkxxMFN3N3dJ?=
 =?utf-8?B?cjVyMVJKR2kwcjdBTXZQdjRsWmh0a0I4TG9aZklMdXlaYlZXcXRNbmNwQjYy?=
 =?utf-8?B?cStPMVZIOC9Ud3pwVzA1VmpLZjM5ZFN4aG96NnJrY1EveCtHY0kxTkRFMmll?=
 =?utf-8?B?WVozZDR4Nm0ySnBndlJ6ZEdFZUpWK09WM210ZmU4UlhJS0ZxU3lDU1VnSDFE?=
 =?utf-8?B?dGZnd2ZtOS9OR2NiYnQvTDVIb3NXUEp5ejlBVWh5ZEorV1RwNUcvS1kvQTUy?=
 =?utf-8?B?K2xFN2d1S0VyZmQzUHVkSnFJeDBGanhERFJ2VjFSTFYzK09PUzViZUNtazI1?=
 =?utf-8?B?eWNlWFpKR1RJczhUZGRyUlpYRVgvYmQ4aUU3UlN3NHl2WmJjdytwTHc1aDBh?=
 =?utf-8?B?WXB5WCt3d21mT2R1Q2xhMTRuR2htelplZ1RUZHVId0Q1Qm13VWxtYStGNlFv?=
 =?utf-8?B?Q3hwTzhTSHBoVWtRaTNIM2NlWGpLQXlLczVpdUlIUE95dGtib0xaSFA3WGJ0?=
 =?utf-8?B?QzZ0d0Rva0M5MWtuNjE5aURXRmNLN21aTTVLanViZVRLbEIycnp0LzhKVjVB?=
 =?utf-8?B?RDJQQnVNYkRHYUhWR25XZU4vc3FZM3NTa2szcDVLUFYrRTB0ME1VU3Q0eER1?=
 =?utf-8?B?QmQrdC81eUVzRmNqRlAyZmJ4WW54ZDJDa3B2dE1DbUVKR3Q0cXVadjhQcDJJ?=
 =?utf-8?B?UXNHQ29ZOEhtVEhCbjJJZ01SN2oza2s4TXJtQkFzNWFidlk0SVJBdHh3OUN2?=
 =?utf-8?B?L0hkVzdwUDhHQWhuK3R1VG92N0NaUGFkOGpPTjZCY0RsVUZDb0tXZXhlSkd1?=
 =?utf-8?B?eXVVSHF5Q0RJQXlZTkFoeTZZeXdHaWVmRmZFdE1KRVo5ZXdxUTJCZDcvT3Z6?=
 =?utf-8?B?WFZ3RlZtRHFRT0Y3ZTZSQ3JhL28rRktPRHFKZWdDd1RKTFdZbGhkZjFMTUV5?=
 =?utf-8?B?RldEQ1FVS09Edk13eW9Vb0VDbEs0RzBHdXAxK1pBM09IRUhsRUM4VVl2Rjl1?=
 =?utf-8?B?YmFwdlpST0FnMndHaFNGS0F2eDFCek42OGJEaWpKOUx4V0VqR09Qcjk4ODRD?=
 =?utf-8?B?by9IaEdTWFI5VWREdXkrcEdqTXNIemV1UzlsUWo1S2c3UTQ1MVZ6ZmFtbk5y?=
 =?utf-8?B?RXRMa2xyNTlOWWNqMW9uc2lJMytzSDlsSDB5ZTdkZUJ3NlpGVjd6VUR2YzRP?=
 =?utf-8?Q?cTrGzchz5kfVCTms=3D?=
X-Exchange-RoutingPolicyChecked: QdtDpNHPykoPJbnUUDrnXH2GZXMH+N9TaxROuVl4P5aWNmCPejqcV6BktWUUiix/J5p1HPFjNlwxW9lIer/frp0eDSrLl2eYMEi4r0E+HF5w3M04K41KhoAHcvFxibHCBN7/ltIgWptRmxFqYe77U0chO5LoD8xvXK31zzvUsf4RS4q4Gc3UqPXUJR9imNnWudbz3pdCjIWxTuU/Cx9s6zPv+LEPVUMLYv0LIQWWgh8jKW0Qhr2d1SO9nxI5aV0K1Brxh7O7HE+f9GpXC9d0BWfUUDjLIcd7R3L9VdpM0WxqsyFzimWzdN2t6/m5YzBh+v/yjyYglRz4UnzINjhC/g==
X-MS-Exchange-CrossTenant-Network-Message-Id: b55f26e0-7bf9-4e43-8a51-08df57d2d970
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:05:21.5291 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nwjV8wzJzu9OPXcAEh4iIh4XF8cf718kNTZCY/ZROnaW4/TUJ0BAHvWBhQZ9wqz0J2ZV2hrw2hUAsR8GcZNlmEdXWDGBVxLKdDW7twViZeU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6495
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
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 1:46 PM, Jacob Keller wrote:

...

> Not sure my address is accepted by pwbot (yet?).. but...
> 
> For the series:
> Acked-by: Jacob Keller <jacob.e.keller@intel.com>
> 
> pw-bot: under-review

Following behind this to make sure it registers

Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>

pw-bot: under-review
