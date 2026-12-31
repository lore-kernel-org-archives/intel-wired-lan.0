Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873AB606A683
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8IZpWxia;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Zb54JxmM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6436180965;
	Sat,  2 Jan 2027 14:11:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zpt_fI4mqyUh; Sat,  2 Jan 2027 14:11:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D991F808C8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899110;
	b=ROnCfduSH4SZX4zFW3smsR2rU7HxRvMntqZiDNqJjp5L1B0WNJLEC9oFR9aapZaM/H6+
	 n9vTXPqwERpYPXsrV2jq4zUXD84jIKqMJZj4W7mibY7evUMi/c+0u/5BBpykr46BZzOjA
	 BZWGwxflPECX5UwJP1GkJxTlTK3hkTu6bswidxXxJAbnlE43NWLmkLYgZhszEct9MV6yV
	 4zAoQ7nzHisY5qgvboIdwwsHmpUbexfk8W3G2KEmQ16Q0UkqPAE8/p3w3IQHalrx0C9pC
	 gfKRmM7LBbKwdr+X6sVVjsnquXZRVEqWrkuoym7sLr9DUfk6qTs8cf7t2ogarVSR0Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899110;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xdn9XhL5Ycm1bjs1HMxmu71+EZTO9qlm1e/1VsK79Cg=;
	b=iPFLv+S0rV8jgMeo830lrABcEp8XKuItKlguogFbKwxvFGBUnj+Kti2JN8p16DL2+7HX
	 niZrTqwAecjLbpzJEoRgQmOhmp9i1UjeKgVwVPSDxfjg8z4K7Nf/t0o1mihpidxHj+dgx
	 y3Dh0+JsO2XJ7R1UTXSOPwe9dN7tbwx+yj4IUQutDFr8g8FXJeEgcg8Zh7DQ+Y1sQmDKy
	 P8ClqOQxaIWOJmj5YGsGDXRogwlOBBekyANt0CnFvYiBjPpuaFW5mmj+zOxoOtsdgVxRo
	 vHaeRILA+sPTkWfK4DR7C0NO12qvY6UxlpjMasNbHdbOXAJ3hWaqBb1EySE1rZUSlkw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899110;
	bh=xdn9XhL5Ycm1bjs1HMxmu71+EZTO9qlm1e/1VsK79Cg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8IZpWxiayO8IPPMkApSRtYIcYElSW7H1tzQ+Bb8L4yrc91SxG1JrZqeGvnSJVBuGB
	 HrQlCPDGD2cZI5lB4LttwxjyoJ+y5PStsvMi+UMzU70QXGVk+LyLLVM2+KmvlHIfWq
	 ejENActOb2rXE04rtrp0BNv8y1P7P7+9LuX5c1IPbCUcKr1XJiouaMBaQBbNrYdKiE
	 Pvfug0Jl2q8uT6wCnu9JGcBTzmMmg4J+VGIp8Fq6/y45n8pmT5/VcmGVyKzCG7zigg
	 tBpCEvNaHHk0mhjxlE3LSDzzWePv5qpiM6X3uxo9SsurWoOSWr3Q7dCj/HZ8JTett0
	 4+oZLc9ILvQ5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D991F808C8;
	Sat,  2 Jan 2027 14:11:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4516E3D9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:38:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 36CEE400B7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:38:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PA4lOJyLhV4S for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 09:38:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 19A1E400A7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=dan@cryspen.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=pereq.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256
 header.s=google header.b=Zb54JxmM
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 19A1E400A7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 09:38:02 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bf34cbec06so27072795e9.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 01:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pereq.eu; s=google; t=1798709880; x=1799314680; darn=lists.osuosl.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xdn9XhL5Ycm1bjs1HMxmu71+EZTO9qlm1e/1VsK79Cg=;
 b=Zb54JxmM14yC9Omx9MfK189nGrCLMSxR7MRgnOX3xnIMCMcYHTsd7XLfRw0Epba2tt
 dtDBu9H+C649eOGpX3qaKzJbPDC6bAo5gout2A3ekyziaSxH3hB7j+GqrdxWO9cUSLkf
 iaf8B1d1SUL4rEOZ00DqjuXSgBS5RqHiX4je6BN0BGsA+h2/1iLqL1RtkS8TgI8FwDFj
 cLBSJXqmNQUdk+oB2RswcfwL8qRp2ZrGc6XU5AVw+SEugUbBzhZgGsA50N1ebwS+XLBi
 lTu5z+cMsZl15P85EEcAzwGNwTV1ezxUCs2SUln4zuq6pNfZA1F3S4fLnu/m7kgmtN9Y
 Tqgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798709880; x=1799314680;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xdn9XhL5Ycm1bjs1HMxmu71+EZTO9qlm1e/1VsK79Cg=;
 b=rBV+GsBIu/3mYylGBQxyBZoGrxUtDYP2ASn4X3Se0ZQuelmIRH4crrYKeq6u3KLDmJ
 8/1cA0VkF4A9gEipluy+sl8C2AVVGMlvneL7yATP5oj81rwB4p3nycfS3WDEhpdfQDxq
 BRPYmVtAz5dEE92C+i036uyCFdCDUL2PG3PxbWcMyQsmyOlpcrYo7I1fQ8rf1qw2pNxB
 kX6AYBesBxMovKGzQ5KTvcr9GmmM2I9wE7UKCGqysrbkTBkh2Spw0mWID/NxDdwusD/C
 CE1thnTZkVSdSPSv6pA6ngErkp2G6eXqLswClNstcVzXdVUqnbbb4jXbkO8uef3h7xN2
 RzMw==
X-Forwarded-Encrypted: i=1;
 AL+hErET/sVpXDG2+0EPnhphqyTL5vas6Td9wVJjAFuTGbTZ3RYTCcNAYLin8U4OpFlpSh3TwQ9dEcpr1ubnTvvIInA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFW1ExJV5Cl2faQyY2dXDjyVVHsVEsjizBcfSbFoucJlsCneNTY
 tUIcAD4J3vp7ROea3LnoLabFZz9RPhxW6e10DjGWbILYvJPQHXUKFkHih3zOFFKUIsM=
X-Gm-Gg: AZFdTZfSxgey6R4WcJJz9ZN5fHLNXoqoQcncCA6TLO8PWdn8QRqKrl8J90La7acH7Fv
 3jVRmWUuALiGF66W5y9HDurGxYuCminRd4RVE16pXqDdlk/1hmoOwI54d0gs3s29HkIiqfL1OVB
 e4oXGgA9Z2rF4UCKChP7QDlY4BPvPPJ0sOFaEWHFhC76Xwst1Y5joaAYR7sgM2Z+NVXwBe8bIwm
 08oZe1rkYxi1bgZXm2gbfA96XwLq6jJ2SpptUCkarPlkA1GRdMO6UUSO6K3gZANvhyabcR5skuG
 euCyfGgyQ/F2FvBnBP3YEM1fH7LGoZifbYBCgq74PDEryegdwn7QRCFjuvpyEJdyFPwNuN+nQ7n
 TfkhA4bwcgDY4P7cSccYV3PlRTQny9Tnuqxl5kgMQFG2ZzPKhT0QQAfu1CuQZsHsDeOX50ShDkK
 opEXaoLZfqx3JkQfdVoMtCUnelamIXjYITK9wDHe6+EX2ra62sCvHZZqJanxq/nhalCSgzXbrSx
 zKCvymZ8arYimSsdRKdDKHuu2qFEacP0VZIYuZkIhFfJG59E9ovvZGAqptDGwBClSYZNSVA5cyv
 R4yGb/WHlrDpzSp+bj8F2vjYsnjJ/825/2Lkjp5l
X-Received: by 2002:a05:600c:45d3:b0:4bf:47a0:a107 with SMTP id
 5b1f17b1804b1-4bf47a0a21emr31132625e9.9.1798709880596; 
 Thu, 31 Dec 2026 01:38:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e93f2sm940016025e9.5.2026.12.31.01.37.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 01:37:59 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:56 +0300
From: Dan Carpenter <dan@pereq.eu>
To: netdev-bot+sinfo@kernel.org
Cc: Joshua Hay <joshua.a.hay@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
 Madhu Chittim <madhu.chittim@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] idpf: fix NULL dereference in
 idpf_idc_vdev_mtu_event()
Message-ID: <azYidIa7PWFY7w0F@stanley.mountain>
References: <azYhcfY6DUqgFQ3l@stanley.mountain>
 <179870977783.3287.15945988212033518109@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179870977783.3287.15945988212033518109@kernel.org>
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are some Smatch fixes.  But AI wrote the patch, I only reviewed them.
Not reproduced.

regards,
dan carpenter

