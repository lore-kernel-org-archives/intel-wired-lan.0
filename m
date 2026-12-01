Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C1D606A320
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 09:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CgKvH+Wc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C16860812;
	Tue,  1 Dec 2026 09:32:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WGY4VftGlQMc; Tue,  1 Dec 2026 09:32:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0567160882
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796117550;
	b=iRg0GxU8UsxOAIot2jrqEZpz0hjjoj/e4mNpNjmktA8pCIBpx/JSLzhNocg7jLxPMXFF
	 7RWVSnp4fYDiYBthTJkeXx041Yq6HgLLTLKBXLudpA6+VODkJ6ti/wzENNOpOqF3tTKFa
	 2/qpKzqzRW1RLhtimeKMl8BtEX8EGLhc9i3CQ9FnZDhAtaSm4mjoG7xhPR3gRLM50w5yA
	 gxEkav7L+dR7L5TGhSOrwduIDaHUW4o0mNAkM+fRKalDiUZcJgBBAWRWYZrhlJeyTRAJ9
	 SRNHpCZTT7dM38M53vGQxMV0SSXsPPhQX4AqxR3rMG47AQhr7GqMffNj2JKqhCT+2lg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796117550;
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
	bh=vaIDxeIIZEnP1YHasC0yHQqge34xuK+W1Fhy9uUer5M=;
	b=OH0Gt6Lbe6iKGIzTuBx4thvhklReEodb8XpAHvXCRXPvikt4nr134b8kbgdMWBRM3lHQ
	 iaTSWl5wLQc5/PewSNxSfBoeBfwLM72e+biARAqGplDIroay4kxgl3VJZMcTQYWvxJlKt
	 B2C5aQR8bE6fQdWicD8YKTfER+CExnDE6OMJVId+Sne5Pb87aPKQU+wGc3cSJMVUajeEz
	 6Hvp+t5b1cmUWjIXdwGApIun4CEWKaEemPV/EG+LIo2D5lgEIZL9ecsa0lSrhOBdUVsfQ
	 SLvclxEidvn7XoEFkknRpKt4+nTIQze2Wyxo0hXinFVrZxJ5+bC9JECloCbbhussoVg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796117550;
	bh=vaIDxeIIZEnP1YHasC0yHQqge34xuK+W1Fhy9uUer5M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CgKvH+WcHM/hZku5Q0iRphBLKXwt6a1KOlxV30cB6qJsvwM8iQ04FzKl3LMp0++sT
	 KJkLBxYRTRyCsdxF5wtvFSau5JYqRbDqBvi+DaL5Rzvydl9Gvi8cQsG1vcWDu3ox8l
	 A3oarx/rEPT0uRP7dh2jK5ihIeMfsd9whZDqeuuVLlsfqGj/IxjbEolR6zigwV61IN
	 mdmeduBMzhp59U7YXX4qRKqejqzQ/lLacTpTCUu43yacoWtOarzy/2srbMyOtJOEex
	 7i0vNx7MkUzJD0OJ3EQCvhd5wDwcq/0x/RTqrG6JEs1+X1xsaUb7gSQVR8hACHhsIU
	 mctAzCLQRmrFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0567160882;
	Tue,  1 Dec 2026 09:32:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1039B3C0
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:32:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E9BEB80FEF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:32:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bCQ7tUg9JHuw for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 09:32:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4BC8A80F92
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=209.85.210.180
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.210.180;
 helo=mail-pf1-f180.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4BC8A80F92
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 09:32:27 +0000 (UTC)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8d9a1df134eso431735b3a.2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 01 Dec 2026 01:32:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796117547; x=1796722347;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vaIDxeIIZEnP1YHasC0yHQqge34xuK+W1Fhy9uUer5M=;
 b=TTyz3us/XNyhWodxufNzmXt8YbSHaUI+PA7HjGxX5PaGpbpt0dOuXt/l5jcA22l71Q
 vyIb4b3kB6YFW0XIu7pGhJLEaFf3r+CxZdcaue8WiejPwnH3lpO3opNEgTDrTu238fgj
 Al5o2/MMSNhc/y+lV0Aw9mCNb+4naWorcZGvad6qCKGfqb4W07TQV/zNQ2H5Nc0RdH2i
 61KY69GdqsjfC1DCQm3v+9QJSOBeAwYHYI8Uy9CHPEjXI2KvuYoO7tJxcOVFx1TKlIbM
 V8H7ehwULKo3Yec4hWH6WhG1BatSo1DhpRlvLP3HepuM7rMM2/89MZYryvpqDQaWBCAg
 GQtw==
X-Forwarded-Encrypted: i=1;
 AL+hErEuxhJV9ZWl/ElY9fPs14LlNXbVrH+Mj00N/sCtOCaIITgKbjx644G+QWEja+FpuPeSCVAbNg1eRxF7OhRsR78=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/BvQGxMOx7FSV8r02oC1q1HyClKseC8V1yHvXVBv9UIgllv2pP
 VmDCN6suOcnwkwBXhubrUSTrNksUIREJNXdIOvlwVn18n+dRb32I9/sm/iEr4Fap
X-Gm-Gg: AZFdTZfuV9v6WkrJEYysG56DbIS6il1eLbETSR45RXqyAGn33SFKSHSIEGDdXz1gfEk
 91UnFbyzg7i6GvbFrsN9bwF9OP40ZnRhJt4ORzW8z0hJFGY1E3VDMZzJWb+U3ZxrOr2ADNqDECd
 J5Z/AlRWjCJ8SnatK3TJ27DUzSU49Jj3jbQGPcU7xpPyczYwzpeo8q0n7ciFhFUbO8gcym2r/UL
 HM+u6d14byJkvNmPZjvrl58LTlMMEbM1f2dOkB9BSg8QrDxcG0erLO3SsFnh29IpopdlbCjcltf
 ddh6/sl+5oQBFvx4TMGfqOFwah/sj7HXClGJlcYQgESefCv0WtZjXnIIcQvgG+gnYUdkhBjB31i
 h8j6HtXqQeUTpqSNMm3irkM26qNY86sixayFKG9FOnHV5R9D6DGxYeyluUNplAbaRxWUW9+lxXO
 VP6OaN05lwRKaIb/xvHSKeTk3Uzy93/k4aS6h8oCWjMJMPBZKIsyHQN4m6LdtjnaDvFN3LB/zVk
 2dNZqynWEkPtjhH3CdaGd+X5kenTmcUqFKDCYEMwzAomLzRw5D+/h5np2v93dhM4dNuTqHR0ZRn
 RuqYPrSWsKPST+sgyyp5ELc+TbR304kcQAY1ajoSq0L9k+ZQ7Cy7sWSuIE6txnqZspX5Icl0wf5
 Vyb2ACMOKPzJENNqgc00D+FiCGg6avxdv79SRq2CCFskAa1dLEA==
X-Received: by 2002:a05:6a00:2451:b0:899:27b5:214e with SMTP id
 d2e1a72fcca58-8c87c38b7c8mr34607690b3a.30.1796117547078; 
 Tue, 01 Dec 2026 01:32:27 -0800 (PST)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com.
 [74.125.82.178]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e485f5sm19715422b3a.22.2026.12.01.01.32.25
 for <intel-wired-lan@lists.osuosl.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 01:32:26 -0800 (PST)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-386c71feeeaso8825423eec.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 01 Dec 2026 01:32:25 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErGjeYv8RJZVyWJC7CiQQGVbMaOruIEdBgDAksQunk3fSqLfqGaF8qVUvLYRc2k9boQ1jiQBwoxBt1sBkj5T3vA=@lists.osuosl.org
X-Received: by 2002:a05:693c:87da:10b0:386:aaac:7017 with SMTP id
 5a478bee46e88-386aaac73a6mr27483592eec.26.1796117545078; Tue, 01 Dec 2026
 01:32:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-3-21e6f1c816a0@telaak.dev>
 <80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.com>
In-Reply-To: <80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:32:14 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>
X-Gm-Features: Aa3M54pm3-FnhQiyvyzO8ljGZ-hV6cavung4sYKUwmk-ESmglFh9Opu0t17ZJSY
Message-ID: <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 3/4] e1000: attach a CE4100 PHY through phylink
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
> Nothing mandates that the PHY you've attached to the MAC is driven by the
> MAC's mdio bus. If you have an "mdio" node, register the bus and that's it
> no ?

Right, the PHY can be on any bus. The one limit I would keep is
registering it only with a fixed-link or phy-handle. Without either,
e1000 still drives the MDIO registers itself, and the bus would have a
second user. Does that sound right to you?

Thanks,
Joseph
