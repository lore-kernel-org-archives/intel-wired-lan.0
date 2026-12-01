Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207AA606A320
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 09:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mWR0D/yM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFC4F608A9;
	Tue,  1 Dec 2026 09:20:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U0uxVf4wdVgn; Tue,  1 Dec 2026 09:20:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 63AE160870
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796116859;
	b=eTa9N5762BTNtaHHjlQNoEYjmolQl6lMVHs9lpSZ9hLI9czJbgG6/9EcxfmPWvv7a7ny
	 tY1Lz1VDN2w60KVJMaKmwGf7ge4sRC6FM1VWk/qoV2nemSm7kCruLUEvoznEbmz/+PUd6
	 ZgTahDMko9JHBXL5/f1qTGK1ZTQNUdj4jZifR6LEVg6/2fwoOByxxhArvwcIB++7fPFAD
	 FHDfWpzIjC+mZ11heRLECaF7EYDOtDMYO0PPun/lbu7IxdlGo4B6suQRh0agYPDMsAzpN
	 kQ23epk8kJ2wmpouDnQHcxJKJiq4mMKAwhfR1Vw9O8zxWmRgxDNDa4nRAfHxTbIxltw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796116859;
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
	bh=sfNja75eTdu3PJ4LZRc2ZvHmslYnviHo2++TMUJxWpM=;
	b=qBa3HY+g6nNtp1ks6yS8vJ0SWSj4V+BaBqmdQ5zVHsYxixMTOiugGcqX4bxTuTqUcFp3
	 T19v1MKrBmx6HbHd9r34urTIY6SD9UPwEjvj3/BWAhQpNsO5EF4vtWf+09XHFtKNHvknw
	 CPhfdJtpZknrZlBFjTBG0yxvHj0TMkBGu5kPoSvxutmMl74T81Ut0gcBEWy6p2+G1jBtv
	 uypedYJrG8juhG3tup2yoGZ+hs3hvDlbQi3HMvaH60MiOH5YFQYNfQe5nHhY8aXN1jl63
	 S+FCwWhz6GsHpCnyh85NHmVkaftYRTJrNhNnJ9yOSi/dTi/vY7tOETxin1fAEIjYobg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=telaak.dev;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796116859;
	bh=sfNja75eTdu3PJ4LZRc2ZvHmslYnviHo2++TMUJxWpM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mWR0D/yMpcuoGDtSQgG/TZ8pPDV3nu/Wvied3/QlU3caAAXHglYwe9UShgnaNxZdK
	 KRrAtqynljG4WbkQ63S66rXLVqHO+YKJGs6yFiPP6UKiUixWRYNrwZNjld6QUBeg55
	 uQGcf4WAdWEfZ9p7OIW5mNPb+Z64MSP4+nUvSFsUxCZ2+CcYf3Mrd+AhFveuYP2+3N
	 O9YCZMY17QEZOB4clSUNoBh4EDLQqGbNBaJT16i08T5jDHHf3osOlvOMiQX69CxWy6
	 aTCY0zDQ3GEVefM53LOM1GTwHtiLYqrW/6ffACbHkvcd7m9iu5CF37EeJGhUVzo9/h
	 mBjWoQMlh5AXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63AE160870;
	Tue,  1 Dec 2026 09:20:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 93F463C0
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:20:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8556560870
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:20:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hvXW1H9-DcSx for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 09:20:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C812A6080B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=209.85.216.43
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.216.43;
 helo=mail-pj1-f43.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C812A6080B
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:20:56 +0000 (UTC)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso1380769a91.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 01 Dec 2026 01:20:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796116856; x=1796721656;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=sfNja75eTdu3PJ4LZRc2ZvHmslYnviHo2++TMUJxWpM=;
 b=uu4GZdHIusuc64k/r6PqlbloiXwywL6daYtxrySn20g4S1+88BC/I2g3/nHfcxFqjx
 DeceRkxKozpG8kp8Voj9Y13opKfzHz6tjOXq5FO89XH2M2UXtBM4AQoN5xWOK0cUa2o3
 3RvG0e+zepghca5yFV4UaNKlumG+Pk5cvZf8xWCgu0/xm7KU45zacIGJMkE0tGR2v4An
 KDgTXRDx7BE4E5kMAJcaDgVhscYsfI6Hfop0JIKgb88Z0SF+CMc5E1vfgps8ZH4UDj83
 w5KvjuXQHXzJBwUZi2j2lAB+oqA19Ds5p+H7CkTYsq6JTozSH0RlZn/f1g9E8LSGWUsR
 VLmg==
X-Forwarded-Encrypted: i=1;
 AL+hErGwl7tZL2MGJoheG0VeiPW4r1plZK2kf4GDwBO0wKUZ2baYgrpv2uXZWg7Fjt873yDKBeotiA6K8XBjyTQ0hBk=@lists.osuosl.org
X-Gm-Message-State: APuU4Z++faOReeMK7a8Kf8t4bztzQNcnIRq1z0hbfZ8+Z6dzocDwBvef
 GcGBVpLzx0yD/FIGXyEYkDvCveTSmpJOVLPiLC0Y3zC8bJc+zDq6sZ/3ohZsAgBc
X-Gm-Gg: AZFdTZeps57o0kzgJus9LMaaKw2N6L2t6jCwKjpGsu2h9zIYYz6DIODO+bXTuTaDTsg
 p64s3ZqtX+vznJ7F9X8eFhS9enJzHn3eEijBXSoVf8eSOnjliHZTNqwDpOCKC2S6i3T6QFtUbxV
 pySe+azRlpanddM7DHOqqfDNFqzgMPaoe6PfNk+UC8oaUCBDg22lYTYLFBsB89qkVGIDBnWf+h7
 qXJ31HGRNxdBiFB7D8pc8Z6lILpbcYdLcHtjoWvY4Xxb5y9PHFKtamrLbJDz1JdvQ6tqegaP1RG
 vPsqxf9PYgz2sK71XgbQFD4fyRLjOdOnHbqZktDoSavD1LUbdbCJ3DmhBkFriMJ0JJk1a30NAE9
 YcuTQQgOrSFA+HEx6ZuFYQmJXmgQ3TLuZS9NF/cMmRnKlYf5QT6m1Umf93izMF+orKkkB5YW1F0
 YgfdJwy0Fgh/78QK4O3lmgmQ5zZ5v19qU07HFUbdffbAtMwYsq3YZ/bY37C78Eia8qt+yjciu0l
 flrYA+54mWhtJMMo7LsUx3KMAVqnUmdo96nxur9uMFsNUM17j+eb75+Ey3pEuAvnMCswbQ6icRA
 1vegWOaidyAyYhEPrIgUgBOD5MKrerhZ3780KaAZdpSwhJbPlxZE0VxXJOLXc5/l7OAYa6GAYCC
 Pxbk0NBxPI73rpkodx5fcTK00DJlf2T/E7yuWg74=
X-Received: by 2002:a17:90b:3e81:b0:3b4:7ef:e265 with SMTP id
 98e67ed59e1d1-3b41c979c74mr32164091a91.57.1796116855637; 
 Tue, 01 Dec 2026 01:20:55 -0800 (PST)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com.
 [74.125.82.54]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d03adafsm20133272a12.23.2026.12.01.01.20.53
 for <intel-wired-lan@lists.osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 01:20:54 -0800 (PST)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-1b546061d58so2033444c88.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 01 Dec 2026 01:20:53 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErGivBcEjwf/JVHAkS0kb6emPVeRpwtsjeHrf1eRlzRU82x7/s0Z0h/TUTatAGPom/qweUv1GcsVUPm8LCF/Z+E=@lists.osuosl.org
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id
 5a478bee46e88-38571417ca8mr54535492eec.35.1796116853434; Tue, 01 Dec 2026
 01:20:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-2-21e6f1c816a0@telaak.dev>
 <4f29e730-b8e0-447f-8418-fd11907ced81@bootlin.com>
In-Reply-To: <4f29e730-b8e0-447f-8418-fd11907ced81@bootlin.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:20:41 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ6xFU0bDbdgFsKcRSujYVRoGQKXoMccRe-hqtxn63NmiA@mail.gmail.com>
X-Gm-Features: Aa3M54pYHVXqXY0DePgiMduU5CCDJuAgq9E2SRVflXfgN-U9kZrNrFPO7L7CFGQ
Message-ID: <CAPY4CJ6xFU0bDbdgFsKcRSujYVRoGQKXoMccRe-hqtxn63NmiA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 2/4] e1000: use phylink for a CE4100 fixed link
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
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

Hi Maxime,

Thanks for the review.

On 12/1/26 09:58, Maxime Chevallier wrote:
> Nice to see some steps to use phylink in these drivers. I wonder what's
> the amount of work to port "the rest" of the PHY logoc to phylink too here,
> likely quite a bit with the NIC handling the PHY in most cases...

Quite a bit, I think. The 8254x parts drive their PHYs through MDIC and
also have fiber and SerDes modes, and I only have CE4100 boards to test
on. So I limited this to the CE4100, where a fixed link to a switch
currently fails to probe. Without a fixed-link or phy-handle the old
path runs unchanged.

> Not extremely familiar with that driver, but can't we just
> check if the struct phylink *phylink pointer is set in the
> e1000_adapter struct instead of maintaining a bool here ?

Yes. I added the bool because e1000_hw.c only gets struct e1000_hw, but
it can reach the adapter through hw->back, as e1000_get_hw_dev() already
does. I will drop the bool in v2 and check adapter->phylink everywhere.

> phylink is an internal framework, mentionning it in an error log
> is only going to bring confusion :)

Good point, I will change it to "phy-mode must be an rgmii mode".

Thanks,
Joseph
