Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C47606A32D
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 23:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FfNwA6/i
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C2D85865AD;
	Thu,  3 Dec 2026 23:02:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rYSOWJrbZYNa; Thu,  3 Dec 2026 23:02:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3FAB4864DA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796338934;
	b=X0BHIUMw6+5d57LdFxIVUguwk7m2Zoa4DeR1Sv0lBbIOLdrpHFoGesJ03i06mI0hXKS+
	 6C6HhzV/LkOValr43CaO3nOYhdzLkaUpGAcwOWsBtxJs1yWPNxrwqeKbEyOwhx87GZ19T
	 ZDmd9MSfmcxkwv9B1Bus0xR0IqBT2nqeBXTzZLSoHJ/rjGVpBP+AsQEZRytK2mHd/X9H+
	 3PCpzKp4BIf1Oqaj9T17uTwbK7srHXhaMSHACTSZzaogG0FMQKHoizEC5dF56Odz7fMeF
	 yjav0+tCZe4L1iyUKIKHgZgc0jO8tGCUfzYdMlV3uoG6P2vbSHY6uYrEpBcZmCmlVNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796338934;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=e0ez7cBPN4XJiWcBOqeM94K1VAgUxk+6kUeebLI2occ=;
	b=UK39DRx0WQQVEFGscO9JpS0uBe5SSKIohRRA5CAnjEcs1h3M6oLWPvN1CuihAedy/Glg
	 YUrh8OuZaAhR+rTjtWLEAF3p/dgqBA0IfKfzlfS7BAe6JDMLxeLCFN0Ga+Rro/ayYP/1u
	 VP0dl5+AosaaAFnIRV8aVxCE71ElNGc2kqqD9KzXgfp+IrEVzhBirhT/VHvZNRx3s6TOA
	 h8gxJQIwVNUSzwzsjwxqUfG84l5hHTfAAOUxtzG01p3irW0/3Vja+BAsU/TS30we3FrLP
	 c16RVgGUXRnZwwBp6b4H/xl80jYTtkx3vEmrCbo5RCD6ZmMQqbBtatb7htHmj1TRgDQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796338934;
	bh=e0ez7cBPN4XJiWcBOqeM94K1VAgUxk+6kUeebLI2occ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FfNwA6/i2fSTowyvnIyhBBnjkicsqSgkA/DeOYYcB9bQ6nGHyOKK78JS4E2c926tp
	 VzfsWw/mob96iNKTJr2BRBX5tC2F1AuMnyEP2yy0/q4xdeRkFtAMdloq2fsnLPXAE2
	 zLy1qd6HuOyXBHvfAeMQwCPL/JQ5DRR94OA9VDUiOjris1oiPLLlLBridiYk8LAhpL
	 3FfeprPVGXWmOAVee8YyrcYBu1d6cneisfKZBVESPHkcxYiRL3qOO6+Z6udCOuFYep
	 fhWoARFLyyQfmRSk54R4sYn2xVPLaqm0FKehJ9O/+JTuw4MilTT1XCpNlTI71SYOAL
	 4eioBqWiNeQgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3FAB4864DA;
	Thu,  3 Dec 2026 23:02:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 73F62932
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 23:02:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6578061B62
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 23:02:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7yK0faE2FF5E for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 23:02:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EDEEB616FE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=209.85.128.177
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.177;
 helo=mail-yw1-f177.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com
 [209.85.128.177])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EDEEB616FE
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 23:02:11 +0000 (UTC)
Received: by mail-yw1-f177.google.com with SMTP id
 00721157ae682-8b4d26094beso3002087b3.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 03 Dec 2026 15:02:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796338930; x=1796943730;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e0ez7cBPN4XJiWcBOqeM94K1VAgUxk+6kUeebLI2occ=;
 b=rrdWpyrxKGZ+eSUyK29kDornVGmxir1Hy9i5V6URK1KZ1dLN+aJYzaPAF5NiwZGrw6
 3cJcaWPZYJNPkU/s9uylyrfamYb1kdUvJaTdhW8ytkM+RE90yWi2Vd1CMG0Klqa0McKc
 ucF8wItsWScrD93ecOLZyNmTy62GLoEyMXdxlfCrBgXS8945VQPNswz/awXm+vVh2yHb
 Rvf8RiZy1d2eOzDg0jnDZx5W0+sWzai+r9G2F3l7n6XmNRCJNpTKVyuSKre8WHYJFhbr
 QpSP960rJSz6FPLCcK7PBWM+Vy1PkU4A3xp3tNuVI06WRfTDbwE84hAI8wfulo0/oOSq
 mddg==
X-Forwarded-Encrypted: i=1;
 AL+hErGn5E7pOhTNSmqow47cspBiee0aaNMVDKTipbXCw/+tn8kij57Ia1ra8J/n1idYQrb9yJ/Sfsv/6XIrbwQeIfk=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/A5Cgxos0S2o9AWLzAXUI/2FhtQOfAXmyeD53NYxdhqsLrXiF7
 TTEBGerrx6A05q9W79HyS8ZbEQoITcvzXio2XdBFXJ992kSErfiIRBRq
X-Gm-Gg: AZFdTZeZQJYjP8jO8iuT7/+vML0LKo9Wm33WBsb0the4tCDqYcbaJeZrlpNXIpPSxSV
 WX9npAC2cT8tENGqUnTjLRalYxHVJvaUxOJo3049T5o93XfBrENBWpGquoxG83X6AThMQesoM8b
 DwFsVp2VtafsQuOtTP8dOiJzzBlqJHEbMa9IuERLwUSHg5f++KSgyJROlA5uD7TfkpfLRsF0FZN
 Js8/OQuAJ/Ks98G39shY0xXoT/d7f9qxZ2XONpSzZmpfNpHJEtaFDGGyCpffToQY5slWd4tdVc9
 nMUVlqbYDIkRBnRbtoGt52fB5ECVSr1gQrJAUXU6OHiWbM9m5/wQp70M0u8tXkB79XWhqszI7PQ
 yLy04iKRtG68ZKhgujs5XgRkbvjmCat7xACmdqjgIda27JAxecSYyavhktyzYAnAoQD2WhhqyS0
 Xkry/kRNS9FnP07cjWqHMX0LlfEEEoPLV7p21fpRdOUlSdg2RoT95kttDQ3Ii02G3vUNWeZxltn
 ItNKHIPltAJeg9QcwbM4ZYUu8aYIcmwTrVLKcVQuq79gkfcIdHWVV1UGwuRI9cmCLB7DfI5QQyg
 EPex+I14eDO+8qa8zP3jYW2Txffv9LoHMP+ng5Uh+Xd8cnirrBfOVhHPOEHb1XPfvnFrvr44BZE
 wGBW7afOER5zBUFw8Ls/CDBc+aHig4EFR
X-Received: by 2002:a05:690c:e3d1:b0:8b3:4b5d:b26f with SMTP id
 00721157ae682-8b660da0ef6mr2281597b3.50.1796338930304; 
 Thu, 03 Dec 2026 15:02:10 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b660d547e7sm1830147b3.17.2026.12.03.15.02.07
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 03 Dec 2026 15:02:09 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-next v2 1/4] dt-bindings: net: add the Intel CE4100 GbE
Date: Thu,  3 Dec 2026 18:02:06 -0500
Message-ID: <20261203230206.80920-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179630953121.127483.54201531801061673.b4-reply@b4>
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
 <20261203-e1000-phylink-v2-1-0a8f80515363@telaak.dev>
 <179630953121.127483.54201531801061673.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 03:52:11PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-03 01:13 -0500, Joseph Telaak wrote:
>> +  managed: false
>
> Why do you need this? What is your intention?

I meant to keep "in-band-status" out, since e1000 has no in-band mode
for this MAC. That is a driver limit rather than something the binding
should describe, so I will drop it in v3.

Thanks,
Joseph
