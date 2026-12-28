Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB010606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 07:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9gG17B6b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9b+nSew
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9146B605D5;
	Mon, 28 Dec 2026 07:51:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AZZxjCo5jeI7; Mon, 28 Dec 2026 07:51:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0CE9F605F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798444271;
	b=nNOZolckqAHbRHRQP5N0fSSB+njXvs5V4cwQq8QwogN9J7HmQVTya57A6vyYasf5vYyU
	 gLrStLsLXouV+xceRrFood2ksuzu/im9W11rBhGjsBTYfI09+S3Gsvx5hk7nHeFelKBiN
	 j76cWGnqrfKWvxFhVpiZS6ew5Ae+gO1rtit15WZj6wwo/TkKg8h6+i/vARiTpNrjfFUdK
	 AIVTRBrnalttchMrP+3VeN+DQsr7FHG880fazBKOgpj4rMflyHQKu3Y3W6SBL6WWU/nyF
	 Y2nwKLTKZBtlbsgbDOaS4stem7DueWWLPTWkJRSQXPw7NDaKEIzjczK75korfP47Xyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798444271;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PTF/lZeuSXOKJbnf7anyPLRLzyHPqVkXG9ol2ouU4JY=;
	b=KthjQ0zsueEgdG0PablKE/UwV3wP84pW60n7xFl8r+LJ2O45pBjYgKnJIeFgprAok/rF
	 dS7jgCKJKuKVtaoGecitBwcI509WFBRx4e/YsT50MRxrJdkw+fh1cZ6p1mDs5SFBpQU2r
	 kCPhbptP2xeKITLlP+E2ZQk+JUeSkSwbrmLdYy1m+gRfPhCGr2xceVB14camsl2ochujz
	 05WJZGCk/7TRPEFgERkmgzwb2uNPRT0AnkDRAXX2VAe79IhYYf+tkVpFKwclh+A+JIYXx
	 G9Jn0vJIQo0It/AK0FgpiLlJYdbcdxDXiXQ+VWlodg7slkDPQHKQOUls0kf/OLDbEcQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9b+nSew;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798444271;
	bh=PTF/lZeuSXOKJbnf7anyPLRLzyHPqVkXG9ol2ouU4JY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9gG17B6boO7BVZxY3j2w+huh/frdQH+Hu+S62xTtWWqe2bwxIxUotakNMxV8KEY7H
	 UDIXV6VtCaWjBQ7oaO1Ug5d1Mo6XB+OK+LqbgP5vT2ZjlcLtu9zEfJQqZwiO+33SWu
	 r/NXjgk97KKfHsIPM24g4XeKAvN2Wv3kBXRjNye1rMTXBfjZ29hh2YKfjznNiOJ+h1
	 bzhX53+mdQJV2Q5f2e8KQsXEKdwDIWtGA982ttbAgUTV/k62J+hivNAHt6yA6Xadek
	 X+wCRujGenIMzVfbl0zYVeRRtk8k4SbGcAXByirR/vT+1rfc9rmM6/y199twZsQeC2
	 rpw71wB4sdcTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0CE9F605F1;
	Mon, 28 Dec 2026 07:51:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C804D3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 07:51:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3E21E605F1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 07:51:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 348TXAFR4Dz6 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 07:51:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AE506605D5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1034"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1034; helo=mail-pj1-x1034.google.com;
 envelope-from=0xbeac@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=V9b+nSew
Received: from mail-pj1-x1034.google.com (mail-pj1-x1034.google.com
 [IPv6:2607:f8b0:4864:20::1034])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AE506605D5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 07:51:08 +0000 (UTC)
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3bba3b1ef79so2738630a91.2
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 23:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798444268; x=1799049068; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PTF/lZeuSXOKJbnf7anyPLRLzyHPqVkXG9ol2ouU4JY=;
 b=V9b+nSew69B3vzlr09UxZ9jvywqwtht9P6NBN4j3m9qXUnkKhE2TrjsVYFt7USR/gH
 8fEXpysc2yQX8vPDmnjuuoLDRXVukaKSoDnfYUClJXsf9k5SB7eGGmXmyUYm1eu5k7DM
 EqYkH2mhXlcxa21V9z8X0SnVuhQvaEtnIFq+4OS8DhYI+pudqyTNH25Y8ol0N8+v2zRk
 P8Lr9CvHhTVBxl/plNDKwGPnaZwrjcdlLylEe7D2Hcd0dYoJpJk18yPhIUGT2Ppk/KRP
 fUPOBemn2qw7vqJjgq8Sn8cGDqAHMGfDFXJkt6o3qouiyW5WWpM24+xpryJe46u9AXgj
 MhxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798444268; x=1799049068;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PTF/lZeuSXOKJbnf7anyPLRLzyHPqVkXG9ol2ouU4JY=;
 b=u330ETF1pK7mfzNRmyQSmYjAt4BjMIinf5al0xHR/rWXchhtO0JXki7kO50VfMbX7a
 +Eiv5+zGkG+ya2JfuQ+Vp/xSfXPwgo1I5Ob1UAcwKoXYoNi9rzluSh8da5pszTdBagp7
 6owscTTcCP2syV63BKrHZ9GEYcfBBFOxhOT523Hfo7+6DhFBi+2Xw8RjCRf+7GMsKXwk
 6vsFM7QKGc9voSw6oplCyzkTkmEez/QoqsOR5o44bdccrrHrCtmb4JAwwQzssnsjCEMU
 xANKz5y9OfJXXYhh94kMpbNHfzXz6d0wEeft6YV38HXWKl76x5gm0Z31hGeT6hWCNR8p
 Qynw==
X-Forwarded-Encrypted: i=1;
 AL+hErFU75GdISgwXkWhTd6OO+vKHGf4ZOM+hwe5eiLhqKnxQYGGQc1GpKbkb++OmryYo+OCaexJSajlpRnFF0p6Ow0=@lists.osuosl.org
X-Gm-Message-State: AB4q+uG7KTq+sCwYcXVXhbgrZFfyRo4bu/qdtEgFbLWt4c/XrhWdXEGd
 HmKrD5WHQAKzJojXDulkzJcTo0vl1zrSXFgNh6+ac1IatG8vCLjpLpCh
X-Gm-Gg: AZFdTZe5f4QaikHug8ULFSiARB0qdaBMOhTJT7EEHV4Tg2+gF15jFfS2Fenf53tX1Co
 +vbikt0uV3TmG+sm22qQpqTLrOdOQAvTie/YmxzC0IhxHC2KwNuMUzfSDhDJzoM/6pNvMcBfVhh
 zHnNeOszx/+qEUjLYsuPQS+Bvf2HhTgYyAl32yhURWA5BRcnXydhkqmzRz5IIGjewxpsV2DuMIv
 w5Ew07YMMaujnD7OrBcWt9dNRliyfAiAuGiXQ59OLBhFDTBtDWBs+9nQRx6Hbjdbcit+GgcpbBN
 0gascozDJUYU/GuVf27i/xIgl7gYpx5bWmyddqcG/mZXnzXirQ0Pv5+cstTYzSazsZZGVqClhzu
 oMfCuqJNPpSlKPZdG5eIASV/2X5nkthTYwWH3/lQCso9AOw5q1I7Otygsriwv6MiNZho5cm80Lm
 CsDfLfFTcuMm0ry1pZCn9IVuLgowk7BXZRZmV82Dx7qpz3SsP32dhWIPUxjKwmik6bpNZzHWQRi
 fkaC7/cNWLVS4PMcCNaIte4Yv6hC6e5GR3pvo74t3vM75QiklSF/brOkuDrn4DzZs/XW2/67ncF
 c/OOuyklKH+cvMVevskLaBniTeerQ3I6RnxgXA==
X-Received: by 2002:a17:90a:d153:b0:3bb:aee5:4a4f with SMTP id
 98e67ed59e1d1-3bbbaebb14emr11192673a91.9.1798444267876; 
 Sun, 27 Dec 2026 23:51:07 -0800 (PST)
Received: from dell ([58.246.183.50]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbd176597dsm29067729a91.11.2026.12.27.23.51.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 23:51:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net v2] igc: move MSI fallback into __igc_open() and clear
 tx_buffer_info
Date: Mon, 28 Dec 2026 15:50:37 +0800
Message-ID: <20261228075037.1968756-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179764851966.382735.3896111902551740399@kernel.org>
References: <20261219024331.2242918-1-0xbeac@gmail.com>
 <179764851966.382735.3896111902551740399@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This issue was discovered through static analysis and manual code review
of the ring setup and MSI-X fallback error-unwind paths in
igc_setup_tx_resources(), igc_setup_rx_resources(), igc_request_irq(),
and __igc_open().

As noted under the '---' line, the patch has not been tested on physical
Intel I225/I226 hardware; it was compile-tested with W=1 on x86_64
(0 errors, 0 warnings) and verified in an x86_64 QEMU guest with
CONFIG_KASAN=y via fault injection on igc_setup_{tx,rx}_resources() and
normal setup/free round-trips (10/10 iterations clean). I will include
the discovery details in the commit message if a v3 is needed.

Regards,
Yuansheng
