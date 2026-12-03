Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43128606A335
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 14:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LoPyq/vk;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SEQCfTmz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2129E40AB9;
	Thu,  3 Dec 2026 14:12:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TI1dPDEgxZhe; Thu,  3 Dec 2026 14:12:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4C6ED40ABB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796307144;
	b=DEUsY8CGo6HN3XkslzWuJlxugNc7A4HqomAkgGLZT7yAl5EK4kwdjO0/GooPEftFS+CR
	 OYe6krabRTZyFyoigUmwQekETGPoBBAJYDvs77BrlU99B5GDqRvhGTTf0AWp8osHwW6HR
	 132SbeeimiirYCKsQRNhfUcWJR8KYIeKJjKLZtBdMFazLW2tsU8sikuhja2Fnfzfk0byt
	 0usMZKcU+Szul4VWdE9Kwj2u5KGbYm4z8ABYqPmm6phAXYupGewIVvNXp1F61guw4mrtP
	 G/DDjwyX5QMkO4pArn5PG9n8uVYo2Rqxj7JEEk5YHVv2/2FFxshUJQ1Ec457YHY8KHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796307144;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=zgOjSWdqLPXn/Sai1wbSNIPXTx29UFdVFMHA3pS2yFI=;
	b=pUCLmglc7V+Q05zKyibK0dxLCZj8ZxdFq3BVH1Oj8+PSa+/mA74gWX48DTQpox0RVS7g
	 hKe945xxg0LRBsE3IhA3a9rkq1/CdqSHlrYQ1q+QKAWui1ZR9o+4eSBYsivtxYItuE41C
	 zBoAC4DZUJlRhAXqMXHWJed26xD+wtp58Mat/zEeNGn+zyGncma6CZzIWgT4sMY+TE5wp
	 hWX2/SkJkzTlY8WuaJTF29dYqeCN6ZZvWH79CTtc/ZiAFbCtPrWGZifpPwsvwZ1clQUCn
	 gD8yCfUp8LklXOR+7TOPl2PF6mNNArkSU8ZENywvWenjyQgcj0wOsCmgOZngGwO1U8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796307144;
	bh=zgOjSWdqLPXn/Sai1wbSNIPXTx29UFdVFMHA3pS2yFI=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LoPyq/vkacNviBIwus64tvznVuZyDFpG1GMuL8YFZkvJJOEuwY6hA0eJxMJhkkjdY
	 HlJpOjoNn+EZbKE0UInFyAmuHoXkD3lLMzmvfJur/oQsEnR5P0HNbVL7z0AP8FqSzf
	 9VG+7LQIsexBYMm63m5WzkUYVRX3XoZbosMRs9QNFe7+NihMZNVLtuiUE5U8g+MnSZ
	 jWrLzR10z/HTbq3cyUnQNVQFLyC62SjKwBdcmeWjh6/O/0q2GG391lzgXRbV0+oXlF
	 xh2XyfQ+VuGxoqN3+7fRDBHLZh3xwFf+MreXLIy8Y+GXyMuJGhGyAAspIY3HsTB5Ur
	 IX2tciu5JvPmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4C6ED40ABB;
	Thu,  3 Dec 2026 14:12:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 01862109
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 14:12:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D641A86567
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 14:12:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d8vl6wz0UD_Z for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 14:12:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E10DF86565
Authentication-Results: smtp1.osuosl.org;
 arc=fail smtp.remote-ip=192.198.163.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.18;
 helo=mgamail.intel.com; envelope-from=maciej.fijalkowski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=SEQCfTmz
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E10DF86565
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 14:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796307142; x=1827843142;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=zgOjSWdqLPXn/Sai1wbSNIPXTx29UFdVFMHA3pS2yFI=;
 b=SEQCfTmzbkvDUOsRwJvlOj/tLnjC7x0J+IxbW+GfJ3VH4k1hKQRE+A+8
 30VMVbkz+GDW7UxjaLS0UkvsA1HBVOxDYrIsg6SnbTbeTuD51aglhO1sq
 FpQn8K1FJE+IHSeyZ6pyv1ZBkqPNwrFT+9fwqVZyV3m7moxdpQCD+LyWM
 kVBrx/1MNRvNkWGxSPGWi3ozVMt7/ZB0HBXbYEHKnt5QVcfM7sgsWMOAM
 uR4LUCe/HsBO80BXVWeV5FGs6P4maj98z7kiMRFX+hmx6hD7F/II+cEzo
 EZdrA2I6H5dblH5phI/GnrNxn0JPigfc47wS9wFEyY2cjVIA0MbZIenLj A==;
X-CSE-ConnectionGUID: p0bT0sZ0QOiqO2X1ci+I7Q==
X-CSE-MsgGUID: t/HwUMSUQuCDoT+LwyB05w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5278837"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5278837"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 06:07:34 -0800
X-CSE-ConnectionGUID: pQgHBTJzSiWVaijCje+hGQ==
X-CSE-MsgGUID: 7+ki3SabSZKTSeruZJu2iA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="14085175"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 06:07:29 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:07:28 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 06:07:28 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.46)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:07:26 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by PH7PR11MB6676.namprd11.prod.outlook.com
 (2603:10b6:510:1ae::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:07:22 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:07:22 +0000
Date: Thu, 3 Dec 2026 15:07:12 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: =?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>
CC: Magnus Karlsson <magnus.karlsson@intel.com>, Alexander Lobakin
 <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Tony Nguyen <anthony.l.nguyen@intel.com>, "Przemek
 Kitszel" <przemyslaw.kitszel@intel.com>, <netdev@vger.kernel.org>,
 <bpf@vger.kernel.org>, Simon Horman <horms@kernel.org>, Stanislav Fomichev
 <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu
 <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, <intel-wired-lan@lists.osuosl.org>,
 =?iso-8859-1?Q?Cl=E9ment?= Lecigne <clecigne@google.com>, Michal Swiatkowski
 <michal.swiatkowski@linux.intel.com>, Sriram Yagnaraman
 <sriram.yagnaraman@ericsson.com>, Kurt Kanzenbach <kurt@linutronix.de>
Subject: Re: [PATCH net v3 3/4] intel: Copy the exact length of XSk packets
 to skbs
Message-ID: <axF3kKV8j5ouxfng@boxer>
References: <20261203095647.3448925-1-bjorn@kernel.org>
 <20261203095647.3448925-4-bjorn@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203095647.3448925-4-bjorn@kernel.org>
X-ClientProxiedBy: DU2PR04CA0229.eurprd04.prod.outlook.com
 (2603:10a6:10:2b1::24) To LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|PH7PR11MB6676:EE_
X-MS-Office365-Filtering-Correlation-Id: 482ef7c4-d786-4135-63fa-08df5146bff5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|7416014|376014|1800799024|4143699003|5023799004|18002099003|11063799006|261009223027099003|22082099003|56012099006|10067099003|261021123027099003|261021135927099003|261021130227099003|261022115727099003|261028144727099003|261021133027099003|261102123227099003|261021121427099003|261026135527099003|261026121527099003|261026130827099003|261022105027099003|261022113327099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: x2hE2W0x/5tVWM3xx3FmM3+TUHvCEGQnRfPvb81KGyXVqQLr2l6x8Cvzr1ye6UutMB9sUSTL35zrmp8pknu9fLpXpWRATgK9sVJHsqaEY2F4REKHDWTbUV5gB9t8RNRjioClD9onGCtj8txixrmkaNs8AbJ0CwzQ7grWVn69wmAzdFT0iJLUAuWoKYk1483pONKa9ziTs4WVeH3e/wA29n4CvLru9HTsIxYQkNO6yXSEdjH5SMmVlQW82egORs40THpuFzMhZXbkxYio8xVIbkZ6jsOVxcjN8THVgyIMzYQToOtbE1qJDpzkdTknvKYPi8ORm1MlCd540rFco9UDe08J6JyOdB5i/I9yMUc4q2kaea794AC2jN8mg46iFwrR5ZxB1+KX0x6UOrqlqTJ5lbdBgUF+zbvkA8MuzPc8z1BtoJr8E5wJp7SJDdC21P8L2QJmQWo+CNHXgaMuHrAUFSLvQ6YJ6Q+3+SPuHuxBDMZMcggkoR+p5wjOV7waOtXDiumZhDwM7UdSkmuHaWYlk5OEHNJrG9rxLogj4s/N+e60tW97IRFaccaXmHR/bcTWf5e7BYOAZIj32+a/6K0dgwN5xlEFRqDTfb2sSp9TpyYLXa6Ex1LdAkVcoYNslloZRoYY38vEy6OQwNuuHZrmjQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB868673.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(4143699003)(5023799004)(18002099003)(11063799006)(261009223027099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261021135927099003)(261021130227099003)(261022115727099003)(261028144727099003)(261021133027099003)(261102123227099003)(261021121427099003)(261026135527099003)(261026121527099003)(261026130827099003)(261022105027099003)(261022113327099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?w4VFqQ4/6iLnUGeWsRb9hY5lgSeZ+62/U6t/eq7UpeiVXAL+3HwjF7EBE8?=
 =?iso-8859-1?Q?n++Lk6Eg2ef4ZXalSm5OurmO03XgvIif58CYXEN9aUKl73nwiSXMLFjpYN?=
 =?iso-8859-1?Q?5madhb29lI2DadLZ53N5BdFFkno9BlzKHdm10Quy34VDJB8YXasqfTBpT1?=
 =?iso-8859-1?Q?vbM3fyRarulO/erd9WeR+f2CDF7+YHrr97t05Wi+KuPkwuuJ/6g57JgivD?=
 =?iso-8859-1?Q?gnFKOHlxMeXUttoZbvvNDR98wLdygePrcE8EAn9wgB2Kru2Akw/4Nra4DE?=
 =?iso-8859-1?Q?pQkDN4GY3s04cCVyKuNpx4km2/rT01D7eO6f6Z0gWH+nm99Qw+JyTxmcxY?=
 =?iso-8859-1?Q?3/2zAvxVuc/D7HC/s79fC7b4WkVruocilqgQIxv8vz9aylVdXMUfgHDd+b?=
 =?iso-8859-1?Q?exfwsrsmCfIAtvFyV2SCzk4B4/qUqEk3bo5R+WqBBtOpNysrJoNYVTvLSq?=
 =?iso-8859-1?Q?Un37PjJU4rtx6XB0JW17SZfh94oHYfhz9CK/09qXPFsEuUHh2LK3Y/lBrT?=
 =?iso-8859-1?Q?TkFzRcX5Wd2DcrtrxOCbNPg0UfQdUvjnLzUxUX7u79TUzhug/vGcB1reeC?=
 =?iso-8859-1?Q?73vDrTnxkKzs9RuQ553WhQTJES7GBrTWtxaXY1TldBnGepsazx+DPZB0Lk?=
 =?iso-8859-1?Q?1N8bSyBY0FfaCleUh0vmjn1RxtAJMgnZZMhXvi8iKC0kQWtAvwZ+MVh211?=
 =?iso-8859-1?Q?jIk343auwxixA5rvN/9ehmna2ekKvYJb4rtCkz2Lywc6QS+JA/lNDRNp4Q?=
 =?iso-8859-1?Q?rnnQ4+RFw+JADvf6ah7P89UCkB5FheFhbB6gCk1AgwUjegqMndADeDfJmL?=
 =?iso-8859-1?Q?K4H0qce8hGoOMVs4sLxwSMhajB2RaxXYRzm9SD/F0Gg9oqbCORV1VR7S8l?=
 =?iso-8859-1?Q?dfebTzn/+asMN+9TIuc6foFLjqH9BuKklz8ig0w/EfMXxuLUiuWzCBeVmn?=
 =?iso-8859-1?Q?pg9CzkzT5dJgPLq2+9QaBTaPJ1FK6IM47Dl0sj7NTIP5FE3scDOE5yL8F7?=
 =?iso-8859-1?Q?Wu3xdS6z0AgHONwBDDpFZR0RBza92bQHkXDMjTRMQbwbBcrxJJsLU64i/d?=
 =?iso-8859-1?Q?OqhC64RWB3MK6Qi/cYd1VvgaG9iiFct3nT26yFOVTJTJJrWszNiIJYjpsN?=
 =?iso-8859-1?Q?2arURA52LSCdHCJkqAk0b+fEgZnms4Klfs56tsejwMIb3DLbFCsBDfFAfz?=
 =?iso-8859-1?Q?TSJsDZMIVw6pmu8nEeU2ZPsA8hTo1myD913NMmrzvbuLGXTISN1GPdZAGM?=
 =?iso-8859-1?Q?W58GRPMLoLPsk4v3s9ojTY4zQpBYDWswD8odmF6IhQPivrhnPxCaE0F8XE?=
 =?iso-8859-1?Q?B69AGqKWYlWbyU7GMKGTfM2Z2eGscIU8AWS12Djmqfop7ODeLspdKF3CPM?=
 =?iso-8859-1?Q?mN+GWfemvGNECnNvk302dmZhPq1zpnUXMrvK/sMsnzNS8Mx8N5zmgU9AEO?=
 =?iso-8859-1?Q?ViObQmCcVk6dVLk93S5n7dPTb4wNdcYvxCuAMA2UhTsnjlY9UteOwwEhbK?=
 =?iso-8859-1?Q?j1US7y9h+d2OqqQa0nKE1AXli6/PoKuwAOPXf2QMcrO4eeEodqI6yqjNMC?=
 =?iso-8859-1?Q?/wJwX4YBEW/PyxZGTE0ofFjfzprh74PudiysjmaFViQaSFtW9UeVBdsImD?=
 =?iso-8859-1?Q?KDqeVcTbyqp1wSRNS53J8BDnFupDsHfrqIc+R7pP3/QbulrzLWQhRZWsQW?=
 =?iso-8859-1?Q?mg5U6jNy4TuWF1MvB+Fm9/BzzUNMwYDit/LgJgKqwYLS9kwWRs9CCQ/vgh?=
 =?iso-8859-1?Q?8G3KbUEydzyX6mU9ZeUzPYGqfYdUdIzcT3B2g9efoTFtBy2VDc6dxXnpuw?=
 =?iso-8859-1?Q?yTq5hArIhbtfL42YiUY4DlxBBJ8aGYU=3D?=
X-Exchange-RoutingPolicyChecked: cmd/kN9FPmb7H3/c3xXnQ8EV1zPYsPHKQYtVHZRzh9xtEVxpJIWwlLowP1neMuzeHU3xF7ViaWn/icKn8g5cfpKKVL68XOuLV1+34y9f/YUz6WfjRj+dR/Tl3C7PSCZjD1uvWVRl8zXzg4EskpvJlOiVzoCeiqjwUbm0FFsbVYcXGOcnByo9cZO3yzcaxfditVC9oo0AP/qE3eyAvriy9byrHcFj7LIcWVgVSK7SApIx2g/ES6MlqsxP5qTA1mNHgWuA+FesB9ppUj6O5/1KnbQok9Nm9T3g9/UPkLu8i0qH/AwkjoLbAEirtwi0OlwrjwiuRdoVPOXJX0lqLl1SBg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 482ef7c4-d786-4135-63fa-08df5146bff5
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:07:22.1947 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jlltLeuoy1JvijHfeWhRnWbbsRIOUbTWlu5N09H/J09LoESrSM9TXL/104mg1S4e8R2OqTsDtpKiy1oQCx2hZckADuDW8+FVLiMbWCUMdrY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6676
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:56:44AM +0100, Björn Töpel wrote:
> i40e, igb, igc and ixgbe copy an XSk zero-copy packet that the XDP
> program passes into a new skb, and round the length of the copy up to
> a multiple of 8 bytes. The copy then reads up to 7 bytes past the end
> of the data. When the data ends at the end of the last chunk of the
> UMEM, the read hits the guard page after the UMEM mapping and faults.
> 
> On i40e the device can already fill a single-buffer chunk to its end.
> The last patch of this series lets multi-buffer pools and
> bpf_xdp_adjust_tail() reach the end of a chunk on all four.
> 
> Copy the exact length.
> 
> Found by an AI code review agent in review of this series. Reproduced
> on igb in QEMU. An AF_XDP socket in zero copy with 4K chunks and only
> the last chunk of the UMEM in the FILL ring, and an XDP program that
> adds 4 bytes of metadata, grows the tail to the end of the chunk and
> passes the packet:
> 
>   BUG: unable to handle page fault for address: ffa0000001048000
>   RIP: 0010:memcpy+0xc/0x30
>    igb_clean_rx_irq_zc+0x8a7/0x1520
>    igb_poll+0x1039/0x4f50
> 
> With this patch the same test passes.
> 
> Fixes: 6dba29537c0f ("i40e: respect metadata on XSK Rx to skb")
> Fixes: f322a620be69 ("ixgbe: respect metadata on XSK Rx to skb")
> Fixes: f9e61d365baf ("igc: don't reserve excessive XDP_PACKET_HEADROOM on XSK Rx to skb")
> Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
> Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
> Signed-off-by: Björn Töpel <bjorn@kernel.org>

Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

> ---
>  drivers/net/ethernet/intel/i40e/i40e_xsk.c   | 3 +--
>  drivers/net/ethernet/intel/igb/igb_xsk.c     | 3 +--
>  drivers/net/ethernet/intel/igc/igc_main.c    | 3 +--
>  drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 3 +--
>  4 files changed, 4 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/i40e/i40e_xsk.c b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
> index 5f5f33b2a097..03dd949a16b5 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
> @@ -308,8 +308,7 @@ static struct sk_buff *i40e_construct_skb_zc(struct i40e_ring *rx_ring,
>  	if (unlikely(!skb))
>  		goto out;
>  
> -	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
> -	       ALIGN(totalsize, sizeof(long)));
> +	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
>  
>  	if (metasize) {
>  		skb_metadata_set(skb, metasize);
> diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
> index ce4a7b58cad2..aa00c36fe63f 100644
> --- a/drivers/net/ethernet/intel/igb/igb_xsk.c
> +++ b/drivers/net/ethernet/intel/igb/igb_xsk.c
> @@ -280,8 +280,7 @@ static struct sk_buff *igb_construct_skb_zc(struct igb_ring *rx_ring,
>  	if (timestamp)
>  		skb_hwtstamps(skb)->hwtstamp = timestamp;
>  
> -	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
> -	       ALIGN(totalsize, sizeof(long)));
> +	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
>  
>  	if (metasize) {
>  		skb_metadata_set(skb, metasize);
> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
> index 1fb5f3cbe93c..a3b153bbb081 100644
> --- a/drivers/net/ethernet/intel/igc/igc_main.c
> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> @@ -2749,8 +2749,7 @@ static struct sk_buff *igc_construct_skb_zc(struct igc_ring *ring,
>  	if (unlikely(!skb))
>  		return NULL;
>  
> -	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
> -	       ALIGN(totalsize, sizeof(long)));
> +	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
>  
>  	if (metasize) {
>  		skb_metadata_set(skb, metasize);
> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
> index 89f96c463f02..0d56466956c1 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
> @@ -224,8 +224,7 @@ static struct sk_buff *ixgbe_construct_skb_zc(struct ixgbe_ring *rx_ring,
>  	if (unlikely(!skb))
>  		return NULL;
>  
> -	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
> -	       ALIGN(totalsize, sizeof(long)));
> +	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
>  
>  	if (metasize) {
>  		skb_metadata_set(skb, metasize);
> -- 
> 2.53.1-Meta
> 
> 
