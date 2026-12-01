Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D11606A32F
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 09:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YFJFyrkX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A1D2980E47;
	Tue,  1 Dec 2026 09:25:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DMc3LU2B0txy; Tue,  1 Dec 2026 09:25:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 17FAC80E0E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796117108;
	b=Lv7ygg7LoYhU/3PUXyLv0qa772IS4Y/THD68OVTJBvtIJySTf+orpKYvBSketVtABnTm
	 yn6COy8dgG+7UEi6YPAxE1EmBbVIG8ZDeWuqPTuyGp+EsqW8a2ByJdyqeHmNybIQ+xiAR
	 N8I8LWrRt09A+pxhIPWs8U/U7Lw34WQu2aZLp1RJidoHMVOFvJ8KqLe2Q4V9dVCf1lkOl
	 0zmhWeES/nyI647TTytQmSUdAGz6Xj3FEkFhsy0vz6orbZc0GlgLLg4RA78sb81WrPHIJ
	 xJcIGBKfaSZ3CZGqD/DomtTNH4gShgu2UdLBcl3OqSBy/BODZYgpx2jNHXqWkpfNYCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796117108;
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
	bh=dq+ID7FAtdcljZ4POSlCeUgAZFqcMYg/JPsUedQ4tyI=;
	b=k5qZ42BKew7UIxnrIU8qJb6Icc/k0W9gM3metY1QhYeyXABhW15KGkg3eTKPnbu9hPhC
	 2N4JP6HGfFtEC6MoJOYMD+F0ztAyHg2VCiHDbqmUYqhnexn2TgkzA4eMSSbiLLfa8/1sQ
	 wSj1g/LJjCDwWhVIzrDOpkarX6JLkCbapTTo6p7z/h0OoLcWMa8QLq+7B1vQ0tE7Qy0Gj
	 eXaie1yoiqBlShvZ67VhoiHveyAv61RTjJDtOTPe1HWf6dA+U3TF3B1KP5bGipikrCGfh
	 HGcrgtAdK7uDe2AoB9cU73qLsSf9kn+eKqa/1oUWKQ0+CvpOJt6U/I51KoRemQiJyiQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796117108;
	bh=dq+ID7FAtdcljZ4POSlCeUgAZFqcMYg/JPsUedQ4tyI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YFJFyrkX3sPNWDr048XXLEdOMTYh984bcgz2oFkpantuxExD3wDPlXZW2pBxbLxwA
	 Zens7NpUnqFWH+hX35SvuQwTKFjfw+DG0Kd2AEeLSRJJUroQBAWsHXP6Gj5hV5q8It
	 JLmxNfYeMv5kb0NDJ1qGg6FD/+r+Ux+4Ex1p6b1XaYbLaBguk0azGP+S9ccuqt8Gmy
	 HLL/YF6v0xtVfjMxX+kSqc57hi1HWuz/ISsFDbMYmCGYQM+SJqE1tYsHXnRLk8oWme
	 b+skZ+8wxrh5bmHw6XTVvTSU4vSANup0/OmV0Lt1zY1F68HHMT/BTcpyrMSaeqg5GA
	 /IyGRl3aJRI3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17FAC80E0E;
	Tue,  1 Dec 2026 09:25:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 612C1A0F
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:25:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4C6536087F
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:25:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J1-Mb2rxjjHd for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 09:25:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A458360870
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=209.85.216.46
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.216.46;
 helo=mail-pj1-f46.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A458360870
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:25:06 +0000 (UTC)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b0ae87069dso4706847a91.2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 01 Dec 2026 01:25:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796117105; x=1796721905;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dq+ID7FAtdcljZ4POSlCeUgAZFqcMYg/JPsUedQ4tyI=;
 b=Ieb6dXJQh6Uqhy8KjSpJLpnq+CtiIMPH2qoEWm+8YfaFAQBUQoLRTZ2u5Bdsjflglm
 bXABSmpTyFo0tSBpKPhdkDPnAKWg1ox/ylPp8IL9xzzrkYPonYWEsfGaxvEf7FCZ/ojd
 Of4c/JP2E+XJ5sF/k2rlp7KiM/RtcEV8FY3UIx+sKSuoyuDgB1TN66ggZY76fRUQ6/sK
 /hf6wheLsi43gGvVIPGGXJQgpi7+mHpMRcw6OPOv9zb5o+3AleVUxOgoqQdFiWUxbxBK
 K4fcOsibXiQUGWLu2xeVo6umJz7LzjCaJzbiNg6RVe81TSGTQ4d3hQ9k+TxEIqSn3Nut
 6EXw==
X-Forwarded-Encrypted: i=1;
 AL+hErEomyMCmcFJ2+LaaU3A32klNLtOFdVq6uePRpeuUSINaTfZdlvN3t3FNeOyS9Ls38u15mlq/6peVKov6cNYBpo=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+GJ+91n/GLUrUQ/UB+dwnjbKJz1pIWtk3CE1GArgRC2w/a/LsQ
 x0xJWPar9VSdyc81SoxjdVqEdjYDp7JDsUZQ0+9t0XIijlD+kPu+A+MusCzMeRQw
X-Gm-Gg: AZFdTZfK0UT41XgFrXLWQOVPVGU8iWQQEGFBdnATDKiKFCuPiw7tG1GBoK+2Lp4JeCg
 wc+qxu8LhAuWEtGJVvCuTYIzyiF3c84Hq+eQPUlbJGY+EteU5k9Nj6XFAApy4gD5UTXbkfJjRv8
 ex5l7pJLpv0MaAOugFN79PDeU+efEIm6jFL/cwhYFNbcoNwJ6GpbbJhBx51L8hEMXMvxg3k2wuz
 kzL4rgE0486y5EGfaZBp36VwJPCY0Wj4fBBwAXuJJANKWPKRpt3bmxkJmtH/z9+C5HxBL8r6C0s
 qAAw6HCi4eQFLiuf8NlV69rtpUeQ7fatGKgR4FReeQ91m/Ay8ADWQJi1D/36jEs3s0bNqQ8yGkj
 TpqpuYJOF98glq7kFdPHX8IOskYbM3n7c04z+BTXZ9D0MuuAsE7tyFgjkbTFQp+SQJcfMnCNBdL
 ro5QMTN6MwitqjDf4B2tqfK4m8i0cr9Sxt/OarsFFGpbUsWX4wo3Ji/+vaCe/N5Z+1c7myelX04
 UdCC3y9kkyrJ6905M/6ySqciQbEjsVkF1Fq57HWgzbe2JOSsRZWMAbncNLdnh9dQ5NEqxco8hCY
 S2bBhALHd7qDF54fA4QiVS/GGOrCqll3qvEIk1dlUP39koSwosESmGqE10Tlkv25LTvqqr3Kpb7
 y3pq/ShulnYHELNpfLzjlnW51i0OqlVaUuYmXfPaYrvZyJ1ofDpBW/8B6PNXfWG1u
X-Received: by 2002:a17:90b:2e47:b0:3b4:eb3:a34e with SMTP id
 98e67ed59e1d1-3b41c8fe15emr33294954a91.21.1796117105385; 
 Tue, 01 Dec 2026 01:25:05 -0800 (PST)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com.
 [74.125.82.177]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ecb486sm59630027a91.16.2026.12.01.01.25.04
 for <intel-wired-lan@lists.osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 01:25:04 -0800 (PST)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso5724124eec.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 01 Dec 2026 01:25:04 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErF+177VvOk3mMLONt9IHM5Doq3eaMkUrNNn1AQAs2ZOab4f80AJOU/I2vXQ07XooGzWeiMb70KhFqrWJlDPGqY=@lists.osuosl.org
X-Received: by 2002:a05:7301:c00f:b0:387:7d6:a91e with SMTP id
 5a478bee46e88-38707d6aaecmr7246716eec.6.1796117103856; Tue, 01 Dec 2026
 01:25:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
 <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
In-Reply-To: <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:24:52 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
X-Gm-Features: Aa3M54piLGfsUZiVGYRGgG0UxIZPAp_tFvd7hj2a3w5ycBdf4GzlYmKfipy463w
Message-ID: <CAPY4CJ7jNYQzHjQZAD9EQdrJPOnXPs-w_sXbnAYSZNuDmg6_Qg@mail.gmail.com>
Subject: Re: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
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

On 12/1/26, Maxime Chevallier wrote:
> I haven't looked too much into that part yet, but this seems like a shortcoming
> in phylink itself. Can you look into why phylink behaves this way, and
> if there's no justification, maybe address this in phylink ?

I looked, and it is on purpose. When phylink gained EEE management in
03abf2a7c654 ("net: phylink: add EEE management"), it kept the old
behavior for MACs without the LPI operations, since those may still
handle EEE themselves and pass get_eee/set_eee straight to the PHY.
Disabling EEE in the PHY would break them. The same commit describes
providing the operations with no LPI capabilities as the way for a MAC
to say it has no EEE, which is what this patch does.

Thanks,
Joseph
