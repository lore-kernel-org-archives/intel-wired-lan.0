Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B75606A325
	for <intel-wired-lan@archiver.kernel.org>; Sun, 29 Nov 2026 12:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=C897eG0E;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDGi3szm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A0A28083C;
	Sun, 29 Nov 2026 12:03:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KkLeOehBPota; Sun, 29 Nov 2026 12:03:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6815C8083D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795953805;
	b=i80KNubV/wymc+GzqJGH4qaDfcBwThNUmlPWVsUX8QHtuDG1BetlxCnlzsDT3uqmoadR
	 zcYD5hvv3zYhFimX2WV3uKEeQWUPG7FBedxRonD2MwzOoUm0UeX5t+980Z2DITsUriCPX
	 SY0fF1UMmYL640ykz6GHsi1Jy3kWu9Xntwa2wYTnkOcymZPcY30dCfT8m9CgyD/R0QCot
	 0k1ynOpoYDpVXZM2DTvkXlKQibTb5cp2lWePsUHZM10vmlHRrTk9ozzdrOMfQ86RVOUmq
	 NTpp2iLhvAZhH6Td5ci2l1pxEGMxoJ+yhbaZ2KovaX0q6IoPXVxWNw7t2RDMRV2splQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795953805;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
	b=bCNXeGWJdmZW7NdDhKBo94W8VaDi1zbS3gCQ3Mmv+Ecwz6Yo78rzUeLt/pJUC5/whR5N
	 d8949Hk3xYvjG78pUyOrqi6VRYlYzi5nJqaHtIffMwGC2a8ItrYhAKPuwVH1hwIIzxlXf
	 nas/SDmbH/LpCew/TJ6b2t+5PRqV8mwUYQR4pCFfjiBJO6sddqCQ10s7pW31GebmTVD8s
	 1NNmKSp5RrsnnwSN9q+k8CQU8K2Ovx03n0CRtuWD1/SgVFGokVUkAR5thuykMUavZte0L
	 lfoxRzqF457naIZy52wNNcpmcGLzMpv1awGhXZwJRAVVVCaupwosj6jOouBY28DqrIQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDGi3szm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1795953805;
	bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C897eG0EWlhx199LDeH5zyJgm4X46XTNuD2+dVacSlZ73r9+m23rrGylw7JUVAo2U
	 uerrAo+UCvdqSr/Xm8Qw2KmSVihf9PZyf4iAHw41YL6YBLq8nosEh5cSvEH+INGyiM
	 6HojUWC3gM7dS0EE/4/NKLs6E6XC5AugwuIcGXSqzfnVft1jAizR8VHnlpDuExtsuG
	 olseZ1vkf8GruHbqsDlstK1s1Qti/QS+ip/vb3ADEW10db5X/N024m2ja4dGgjr7fw
	 4MWzTWFAATmm5m1yAfqauDRtcOnqnqwNH7k8t1B1OXU8fsx5kduH+Ga9qnSRMyx41m
	 fr4zbCjtu0p/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6815C8083D;
	Sun, 29 Nov 2026 12:03:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CC3543
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 12:03:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 398538083D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 12:03:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SmEwduJiE4rD for <intel-wired-lan@lists.osuosl.org>;
 Sun, 29 Nov 2026 12:03:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3C2B78083C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::531"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::531; helo=mail-ed1-x531.google.com;
 envelope-from=emmaonana18@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=vDGi3szm
Received: from mail-ed1-x531.google.com (mail-ed1-x531.google.com
 [IPv6:2a00:1450:4864:20::531])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3C2B78083C
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 12:03:22 +0000 (UTC)
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-6b54c019db4so1451258a12.1
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 04:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795953801; x=1796558601; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
 b=vDGi3szmYr2NBwVRLAh9tDhf6FjypYl+oNd8XXYqC6jqIEErYiWPJms2O3yQMGA2qo
 jP5iehXgeoS8Y53fqK6x7qb8Hg1XUc0Ti/J1MD6JVdo0sKsmggUSI2hm5MydJmD8H0KT
 3gdHpyW6JXhVErWVAjctmnnXu+dHwXC8xjWKN+t59kMJ4JgEnE9uISDs0ZS2w9CnRFJu
 z8HJy0gYrthZxS0/ZiFdnyvTlOkoybnwchw1ogxbyJ0Jh/urMEsKI6DU65wQkhRwlYX2
 GgkFop0lcd53sEyRhGwix7D1xKqTNvvL6/1szXf6l02bCT1anBtmNKb7bDSifE24NpkW
 1CmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795953801; x=1796558601;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
 b=Tu7uO59b0xB0X79B09uJ40OT0OPU1GnAIzgqYmoVj3JkKSWldwrpJVwD6oksayJQne
 HuAuyzrUDj7Cg/FpX3weiDFIBCzNOFwjB0k4EuvI4FOvgY58ljKNQKWaEZTYVqQt3+wB
 CseyZJSh5TbVo/gjE9JgdwMY3X0jQqwT6m/Ibr5LwUkgJgsVhfWLa2FXVwF4bwI/awR/
 fN56GXR2erdh7FfgKRiAbaZ2+pqEz8vbURwpSbuhFKV4BiO8gKe48Gc+sjEeMeaQZcjZ
 /wD5Yd5ZcRTBfY5Nq9MPsfOwUrascloX03xCoRhiC2XIv50uOHNlVM5AAzZTy4tKU6lD
 pNcg==
X-Forwarded-Encrypted: i=1;
 AL+hErGtauJ0HiDeb2jZ/IaSueP10Wz6U0FyuO/WVum8HWg/OQ2TmHiwlyoEGg7Z6QWWQG+c1XTcdzK8s5gAUbFVTp4=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/pHGS+MkkOvATaoqoujYoS2430hzfzWArsldmyOA8ZmXEC9nfI
 HA4c5O0UCGnGMAq5oQSy76zRKGk9jA2DoKw5gRnvT0tsyN9Szp2Wwp3m
X-Gm-Gg: AZFdTZema/HF4ct8rgQy/Jq6sXU3ZHVCfuruUsVRT+vSbbvo2gzur3ksbnNRsAzltGK
 RCSGB6OX3XwfdR0chSAdhBlFBknTINCFjK2pdQoLw016TsRUUatdX1JlGaxedRIUfE4dKWPkJ9I
 7xkCvatoD5NULtymzkrkoi8kM4LoASkHjO17KDDUcXqHfnOeABUIjyCaH6DMc0k54a+y6q1gzTg
 49tzvEDsY3qaJOjzVhd3mk/X3XM4TqOMZ/5tortR0hpPGx4V6Ui+XYnSl84iah/lL3KFwa0yIJU
 d0Pq0yeBwd9Tp868Sy3T837E7MeynA5I9d3BP92cE9Qtal4k9op0zX3rMvokYISG4DD0+zJ71Jp
 cGCm6UtlmsrAFpgvIODemJ3SwqY/q5bFZoL3CM9ltGbL1Y7XoMIjSPRHFBI4qgRfWCsW5YeUOpJ
 4n4g2e43vCBHArVDyx8EkppXTQs37hC8w86RLbEl0wEvGew3SIK/sHoaL/6vOydiY3be1Jz2qUJ
 bXdiaJQHrP2YF5XCqHiPB5qrRiqn+tJUIlxF4Z93htr2yaLaFSihmqgiz00jkDA3ksgbHQsXE3J
 APa0fouVhcPU0ix72+ejui/tTZ9P6fndAqF0xS9ImjOuMZblv2GmKxZASZ5slAf59Q1t+A==
X-Received: by 2002:a17:906:91c8:b0:c2e:3698:dbba with SMTP id
 a640c23a62f3a-c513a829d8cmr2146927266b.4.1795953800655; 
 Sun, 29 Nov 2026 04:03:20 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.21.47])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afec177sm1061043866b.72.2026.11.29.04.03.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 04:03:20 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: takano32@gmail.com
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, mchehab@kernel.org,
 aleksander.lobakin@intel.com, aleksandr.loktionov@intel.com,
 tudor.ambarus@linaro.org, bvanassche@acm.org
Subject: Re: [PATCH v2] docs: kdoc: fix struct_group_tagged() parsing
 regression
Date: Sun, 29 Nov 2026 13:03:07 +0100
Message-ID: <20261129120307.14359-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179527340172.2367332.3292077208678045371@gmail.com>
References: <179527340172.2367332.3292077208678045371@gmail.com>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Takano,

Thanks for the review.
I already sent v3
https://lore.kernel.org/all/20261129114700.12614-1-emmaonana18@gmail.com/

On rendering: My plan is a follow-up after v3 lands
that keeps the fix localized to
struct_group_tagged members.
This also fixes the warning scope

Thanks,
Omokefe
