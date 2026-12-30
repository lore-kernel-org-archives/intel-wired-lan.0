Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0064606A68A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 12:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=o3VrxqDZ;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gI4zdtd3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 85451806E1;
	Wed, 30 Dec 2026 12:21:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ZL6DPTNpfdo; Wed, 30 Dec 2026 12:21:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A5D1C8060C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798633298;
	b=VSJvdcxdBtw3y5gyhebgzED3cNhklT8mJppLCS3IVwsH/Bn8L8VkCz8zKx3XGsZZWYPV
	 wQhmTG/+SiH4mnRHrmdjqo0uM+xW5DsJh3n+QZR3H0EiFtWBa5UK2saKPhis2sH+LP8Eq
	 zBv79UKyM0Jy/m5LUPmhppbG2i2XRkM+8GuCiYYHTRR7rRmXnhAcZWxHDH96VoheLnwpv
	 uBcHwr8UeG6oE/36x92Exq/dghsmnOZ7XUd4oQsuxFoMwAfKubfIopZFm0lfNeqr9tyOL
	 1RElkHPpIS3sTfxOBFvcvF2Byc8eTqUna93QtzLqO02NYSAtdrwRtf/AULDa0ChePRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798633298;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
	b=WEkXGKMa0zb3W/gusss0fWykISFMoEESkCRrGjE6w6BybUwuB99ZThG+ePkhNYrX0gMY
	 2gN2vm+iEfHrxTC2AQTF3JmATI4AeJkSt4ITykiROZ2em5htDj27HHMSZciszVW2ISj7E
	 dRGSZavcR/6L3x/piCxembLoilnbVLkEVkxufdYgesIPn3CsdQwhgRMeEWXc7r0LLpj0H
	 CPmNfeGZi6Vamzw+HD4NIavveQtdEGFKxNmyHG/3Yc5GksRgVEFSkzq2vOV/eGaTiyxPa
	 UHKDsZ+sDStJw7JqzkDWrscAm834iCqwiwUssUNS7OuCGGzsEl5DHoolKRvnS7hUs4g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798633298;
	bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o3VrxqDZSeIueJngzTGmgdF5P2bcsf4w3OJVJNzGJ5O4hPzDrfQ2EDfcR8gfspKQu
	 Xo6e/c+Pt79CU+iYd2WkENqGy8WCybVhY0DPDKRq5g8xSZrYFvMskb4+QkuGeyU9E8
	 iLwqW9rAFcE1VH+qOXrnZ8tOvpO73KvEcijHs0YaANHjcbLBuY4abbv0O033fiySbB
	 lvUyRMQHWVfCTXihyUFgISDkS15enln2SHFc5L7422e/nOiGMDGB217yHlWSQA1SOi
	 hA1YfEOY2f70kG/xHvNsDqidD28UB1eVdWRjdA+R4Udq2PmqjsBMHtr1PeSlOPmmkJ
	 XfLsOzIfxT5Mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A5D1C8060C;
	Wed, 30 Dec 2026 12:21:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 087E4D3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 12:21:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EB689606B9
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 12:21:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9K4tcKPZSMPs for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 12:21:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5749C606A6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com; envelope-from=an.wu@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=gI4zdtd3
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5749C606A6
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 12:21:33 +0000 (UTC)
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 4E28B3FE1B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 12:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798633291;
 bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=gI4zdtd36wN/nymvyYDBiOYnQ4xyhtBIj55lZu2Bro1k1+A7OZoTiVqWqEtxMnl1S
 LdvYy2cZQnkWZ5pFB9G8ZLubB18xcfi0SGZYLWX1z3r/CpRM29928rtvlKbffDG6tK
 5zO7VhU8IZT1bt+qPAMQJ2Opf1gPuP1brcaVP5C7omfllPowqrW0d8USy/xJI2czre
 5fRSTfWpP4TKoIrF6AUIsmJkqZ2RvUTvfKBs60GfmVPFX50jU67ApC4PGxbH1WiWBv
 ZGcVdTmT/QLnI80FFrrFPO6luIredUGlBQX3ezOKzKjUq3eKAqi5kDGO0ZHTnpukAh
 I5OheiECOr7ISt4YDBOv/EyY3JftnIXQUn5EUvrZcHPG57jdVETwXsKKZB2WZ06sY+
 fxYWhogzJZW/l3bfN4pS10yWujaPrXYrgTJm3g2NqnvcA8N3ulbGpiLY1EkVMfhp7Q
 PnjSkTvX50VzafBDgN3bVJeZGJc0sU0Lzg41mAHkRq1W8Tbm1x8YlgqF7RHb7Nult5
 S6pILrCQ89ADVw1FhLlLVCjEzq9FRgL1g5Sve886k4sKmbjwXMKKMlI1jO0XD6bkMo
 1Pc0mNm6Lejvs/2IauJvvv4jp23V3kW5ifeol9IXsOF2foNETmLCYibvwtvj+PbJcq
 1kfzCzkf3hvM5KqJ/C9sMOAo=
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f7160c221dso21015555ad.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 04:21:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798633289; x=1799238089;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
 b=p5EhCuu8eB7dAt5+Dzgn+PUCiKwpj+DvU+43k6HWo1JgJ2dwyAwI3uF2mMj9uGUEh9
 9Ni/IkfJD7sDLAkBuExGxzPN9aWvqBeM8jHIVHbMtZtm5JL8Nz24VggsetFkMrxgcCNz
 LIwD7rcqw3XUqky7k0gTOAjVpnxM6S5PBevznlBV4ogBnvBEzIWelwVGZHBhJQ8v7pyJ
 HWUvmuse7SeiQO+oj+/9d4iv0UFvbML+hHnQy4FoxGqUz04i/Y8Ghf2eqi4ZGUK9bfP5
 I/hmNMywDd8gKlLl36T0fSHZ3ImF5kvNF/xA5EiZKLAJuXjdBs9KJqirfR8vBjHoU+Pt
 pTHA==
X-Forwarded-Encrypted: i=1;
 AL+hErGmMBl1HgIAPk1EKwQtzfE/CgHQP/3wd2p9wtfimENnTA+a+FRPyMRX+iqgNZuSr3eqCOcUQejfbspJOkaui5A=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHpBcQ7ZdGIHuQqFATMwGWRwVv75oCt3EC2hn1uQpkD1xPAAu82
 gfg4jlEC4TyArjojasxWZz+E2t0hZPFJl/o6mAOU8jnCIcolm3RSuNbS1PG/1N8YLax2eMs/+64
 rS/tnIwtYubo9bHljhCtU74GOWSvp+AdjE70sfSdxZ9O5DMMCZJwCIZJZsuixSK2Lo15lrllWZO
 FHhQoCUZJ58tA=
X-Gm-Gg: AZFdTZdTbe6FkWLcgQO8fLgQs6w2rpVwUSr/z3vuJawDMFiG5kJKtyCU19JITNn4Yf0
 +KRenZ/t6g4HD+4A/RO8kvY03AvWOGFN6oEoJWdYn92T8q7LIhU++UGVfIPcWllitriBGgTaKto
 +6XNXCozFepco+NtywI9mQkpUhk4eo7MXfP5sYC2zt7GDmHwNyNVR5mRGDq5D7teSx9F0UScv2Z
 efzJdmsWZrPGnUxL865fjWnXCbqGpYUOjoXnC6w1G2jmTc6RnTXzwtpK/NM58byNMXmwwiPN96X
 IM4MNjEa+2wWhHYLkDQHW0C9zANN0SS5ucizOs1RUcB8MnYIoupyx7LtR/YH3qFtE5kclYhguu1
 UGphKuHokfgnkdZw8bp1rTO6wXJVCeACfff/HsIiBBI+dhcqCZiskyKonCJbMsmUjRd0aCs33qP
 P0rIFEJ333SbhMK/fyHzt0sT5a7icrzFYo+Td9ad0x2Wz41bzvxVHJuvXwYqjmjHZ3pnMQOkAoN
 vkM/E6yth6i2yayA9anZk7LmEdkWjm4mBYjmKaI8LS9IMrdmAlMVXXeINbVvu3Id9+2m70vtd1U
 w7W+s2a8kQ==
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id
 98e67ed59e1d1-3bbbaf8b614mr35092403a91.1.1798633289532; 
 Wed, 30 Dec 2026 04:21:29 -0800 (PST)
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id
 98e67ed59e1d1-3bbbaf8b614mr35092369a91.1.1798633289093; 
 Wed, 30 Dec 2026 04:21:29 -0800 (PST)
Received: from localhost
 (2001-b011-2008-0239-9eea-6db7-f2f0-74b1.dynamic-ip6.hinet.net.
 [2001:b011:2008:239:9eea:6db7:f2f0:74b1])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc919094a3sm16973701a91.2.2026.12.30.04.21.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:21:28 -0800 (PST)
Date: Wed, 30 Dec 2026 20:21:27 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Chia-Lin Kao <acelan.kao@canonical.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: add more Dell Pro systems to disable
 K1 list
Message-ID: <azT3R2ds2TnprzOR@an-XPS-15-9520>
References: <20261230083323.2324323-1-an.wu@canonical.com>
 <87c3be0c-ef2a-4b0e-a7a1-b14fdae4a5f2@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87c3be0c-ef2a-4b0e-a7a1-b14fdae4a5f2@intel.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dima
    Thank you for your information. I will give it a try and 
get back to you ASAP.

BR
    An
