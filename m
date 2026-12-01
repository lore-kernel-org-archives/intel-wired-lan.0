Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39CC606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 21:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pC29Pug3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB17B81E73;
	Tue,  1 Dec 2026 21:27:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tfON3coMsmEg; Tue,  1 Dec 2026 21:27:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 43A9581E7F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160467;
	b=fX+TqB4ZNBKiL1k0yk/YlXAgYz+Ve61GrWnf8haeDLkCyQKSFHZm6qFYjZkvRK0TEPUV
	 nmjTT5ktwa81QNXJTredgDxnjyv2JaibApw3uCbuM21gXWDKNMP/egc72EW8W0BhRaPgl
	 CtC5WRP7iBZlh6d3jFSU2PhgoQsBVvJKYsEc2OYn/o+WatWSDqvYz7BAhS4blsokRDJwO
	 bBnUUqyIUf/zQieHob10VOC5LozAGdvfqNXc2L+mfinFfxLLHA24enQO5T4gl+t+b5IKo
	 44lQtKxH0D3/G+JlWwFZJD6795MSqIvXmgHbC6svGm3i0hyia0q0ZPyRAIXgvOmVggg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160467;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Forwarded-Encrypted:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=AzCiq1f6VKseie1B1LSGhDeGyx3VMBRjVzC3fUHGyes=;
	b=pkwlBS90flQkOrUOf9O08o9iPqUDbFlnUP85lXs3qxCVpulb9XtQpTGcxM6F1Okz2YUv
	 YGuT2ade16f1I9HuwysiYa9k4DPhsMr4hiPcXfd/2aKJ6ODhjxHOyhTgA6A9YcoQMXvEl
	 0ca81v22quyNRMh+VJKq3FEH3zCzhbuIoIMwf3wAcUfqtsHPeqWaDJnT3n3Jdfofynmyq
	 q3FRt4xthZV0QJWRN3vb/XVGtjzFTpSNJbls+RTp+xA9pDgjhR6QViwJZDx5Sshod/rBX
	 zyQMUw6nBLTBRZh0aXjxsz5w4k0Ze+bXG/5fewK5IsRFrHN8NYAhPfttPNyzVfX0Mog==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796160467;
	bh=AzCiq1f6VKseie1B1LSGhDeGyx3VMBRjVzC3fUHGyes=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pC29Pug3Z9Y6E4VwpVHhwUw7//cMpnk3xAV8lq3kpSZLQ3/AB92KRhnnJBBRekZfq
	 MKfcuJzNYRoWUORf1coKXCY2E2XmKL8ik2fuGb/iBL2JqWzsKmJJFHK+zQTzIEJgVc
	 9oZLhzH6DHl73kdqXRqTpIA+YWU77dAkuGlF0gsahJBovh0ZrsHbOkH25+djQ9lA1q
	 4TUuv0Vk3e+Q+Hj+xSQk6+PxyDIbumrDRPwwUxaSy9H9BYhVyrkhWkF1hBDbC4ccjF
	 tb89yOOoR+ktpl3bi3cZTZtszAr9MK6+DZu9JlNNJAWb1gVOlOlYDIxBK2b3/uquIZ
	 JsEainHwoV+hA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 43A9581E7F;
	Tue,  1 Dec 2026 21:27:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 47691472
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 21:27:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 347C4608BD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 21:27:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WsJ0PtV5O_3T for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 21:27:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 690C66089F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=209.85.216.41
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.216.41;
 helo=mail-pj1-f41.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 690C66089F
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 21:27:45 +0000 (UTC)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so2068158a91.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 01 Dec 2026 13:27:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160464; x=1796765264;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=AzCiq1f6VKseie1B1LSGhDeGyx3VMBRjVzC3fUHGyes=;
 b=knwSYApL9mAwmDf2aK/23hWprWVAfLAXtfyAe3jg3cVz/20p3ro5RAjpo6WcuEJK0k
 ze35n4xdtd/PAtI2uUvIwNj9/1MV7eihYLaJHkszVGRqYZ/YWvrlwCosE5AiFreTe77b
 wUfoCNSh6WvdGjN2fx4EGQ5HPPOQXhtMjlTnIcWZTt4eC1YIOtCBH9QCURbnrBwS0V39
 XkiLwfB0JtbHWO1qpVVW+UTjO7N8TkmgMmIueHSI26/eQHhaZyZGpt2V7VOVd3+oqgSA
 BQVNQYXwYloxPWds04ETgZaWo7sd49JXHUxa+yroMIYbbWnOtOvCkZmRh9aTDvnhfa2Z
 X0+w==
X-Forwarded-Encrypted: i=1;
 AL+hErE0a1DrixDXMoS1eXjBk0kmVV0vGlvuvKx7if686HZ1Q7ISm9/9Q9hndwoXmRl69LR+LfSIH+PZ6SLBuHJtFBk=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+GaxLdn2FSRX7UtDy4e7804is+A40pTemSRpPGEi9jzL/vM1x+
 5+T0ztpfJgkBU+N3byBtlEtw4fid5ljtbVro487FIWBNRakMHQXRjDk2ssUke03D
X-Gm-Gg: AZFdTZdegqkOueOp8PUnafTdiOsTrQa5uTiHT4a/XT5CPpWS907bkEZolpAamnDFVv6
 TAdTqpTkj8AHBjQgNfo4ckPiss6ggjNpzcsi53KWNGCBSNGNczxD7A1AmA+D88iRRzuiJDDT/h1
 4N1vU5/jYjY6l5eoxLIPbFA5LJpyOdxHygY8LZfOR/X5ViKEgbbuzStj8PIm++LGQDEECGYt2kN
 l5ecu9axw2ngGwVIqqYoMYzPhg5HxDwdXBDUIrBXV9nSi2Xf1Pcy9JOTsZ0UGOoy2J03o3P/kph
 3RHxiXXKi6EM2OPAKwcGoKQVLPLIEfEc91uJo+oRCYu8g3xr/uxhphPzxUpXuEohtep23HoxVTo
 QKEfmN2rh2JD9sAOCRJgJsItNVh+dVlTlPOPziB3FyDAmXoiXlgWVJEN+/Rj9qJby5an903BHxv
 IHfkoxw2PhQ+8zkPgWNbVolZuMjW7p5vHllvMGh6UFAtAn9MuxdAqzyOndvcgjlfyusDgPpEu6b
 KH7pkHsv0xpnIoMxLd0PL+2GX2HIszt+7W2NwT9RLHUomNjUaanXdqCUZsRjnX/66BT5AR15NY6
 qVkj6GJWxNLoIfihU/Qfu/2Vzt86vEqL2d81qKrhkpBHq6UhxCKLo4t1D4yc6sYcBfsyov82f62
 Rl7lkVQPwHqSTpmqSsF2XUK3jNt41Ij7KvuEtJgM=
X-Received: by 2002:a17:90b:6c6:b0:3b5:32db:12a with SMTP id
 98e67ed59e1d1-3b532db0513mr17535374a91.19.1796160464321; 
 Tue, 01 Dec 2026 13:27:44 -0800 (PST)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com.
 [74.125.82.52]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b495035339sm46356035a91.0.2026.12.01.13.27.42
 for <intel-wired-lan@lists.osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 13:27:43 -0800 (PST)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-1b546061d58so3836339c88.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 01 Dec 2026 13:27:42 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErFFjxdkIxBCIoLvLac/gG8v1kQ10B1HiOjvTCQGu7+NHJOeYAqHEIeT8rDroaHeXcQwApOzvldmTi1HrOI1e6w=@lists.osuosl.org
X-Received: by 2002:a05:7300:cf1e:b0:36c:b138:651e with SMTP id
 5a478bee46e88-3857093fd1cmr43336169eec.22.1796160462278; Tue, 01 Dec 2026
 13:27:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
 <50513673-92e6-409e-84db-7f3b5c45db83@lunn.ch>
In-Reply-To: <50513673-92e6-409e-84db-7f3b5c45db83@lunn.ch>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 16:27:31 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ76jnD_xGUTMUUkH=dOaOetmO6BAoqUX_scpmT2FcuZmQ@mail.gmail.com>
X-Gm-Features: Aa3M54o-V1twhjycVptAzq2C781yK3WOouS5tkLW4cfM9KtC2lZ-5fFnkS7Gwak
Message-ID: <CAPY4CJ76jnD_xGUTMUUkH=dOaOetmO6BAoqUX_scpmT2FcuZmQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
To: Andrew Lunn <andrew@lunn.ch>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Russell King <linux@armlinux.org.uk>, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

> This works well for MAC/PHY pairs, but not when it is MAC/MAC. I
> assume you have the switch inserting the delays? That is O.K, but
> having a comment explaining that stops DT developers trying to sneak
> passed a phy-mode = 'rgmii' for a MAC/PHY pair because there is an in
> tree DT blob doing that.

Yes, the switch port inserts them on that board, and the MAC adds none.
I will add a comment to the example in v2.

Thanks,
Joseph
