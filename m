Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849EC606A33E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 19:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ZDBeBN6R;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=WPeIQ+R1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E9CF40F58;
	Fri, 18 Dec 2026 19:06:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S8KHbqa74yTN; Fri, 18 Dec 2026 19:06:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0BCD940E0B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797620789;
	b=nU8kYhA39riQzlwYN3F4l7NGhurc7CbnpR11GvfqHrZuCNdGb9fL4ooC7YGkU1s7kQNi
	 SjqkAoVfr++isP0G3qXN+WrbzktJo9YFZRkxnqCXrxNtk9cjAt/W0j85GbYFfmo58Ske2
	 3swy4gEIuGKkzUeEAw8JErsA7iAAYpQ8G+LW4kYfvQ11Tpfk5EnwXSN9+lSLE/eS6R8jW
	 K3LaYH46S0+YGa+mlZ7NXVb5otIt1m/ZJQOV45l6W+nXVYGvjIphWDfzkWxs1p8pXje6u
	 FKiFZ1rGzzlrgms42yX6KxqQKpXIsAzOKiBzetlAaj+o7U7u1GQd3QWIuZsH6zSXCJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797620789;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9KNajXaLql/gmBspV3MgzPyvZbr5CRcKA9Cf+j7p/Fs=;
	b=eh//zHHXAlNOC9cvunjFPTkGqYiinkcXdVCDrpT+EDQMnMfOasC0FeLUiCQw1Ug+4/GF
	 7uSLtMGmt9hSZWISbXSDgVmNFUeAu9BQa/MmlwWFYXRjh3RFhbDhdEuTWzRPYRPjo2ors
	 c/RlLLHFgxKVlXoQX7G+5h00+HNbd8MCPygIN3KukLADlV3n27LEr30V+IuKGuNwK5286
	 t7OzV5t0vSD5iyW51jC+k6Weyrkzjaq6qJQ8DGWk9nk/XmSbaxm2/2QTtC5MGRfbFEuKz
	 iBFG/M2p/MYXGrBR8gMJi4QNoXyMLPRF+yWidt2nNbIjM062l9Ix1P0qm6c1G0xMQvg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797620789;
	bh=9KNajXaLql/gmBspV3MgzPyvZbr5CRcKA9Cf+j7p/Fs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZDBeBN6RFpA7rtKeCq5svnIMpCW+L/x7GGFf1ZLWRVMqvsgg1pKSAUd7SB6L8qi1k
	 CY96gnWlHrXBBD/NGrJg+3BTa8GVlZn+c9STiv5NGBtI+AkrojSUPTUnUjRHy3+Zjz
	 wmKtQBrebVB3iEZNG5lSkkeQhJl65CDBfjEwo8dJ74Y1OJU9HqwKoov9b7QWW34Pyn
	 cgPYvL7X7mb7zwvV2X4EQyhretGxFb2GJa+0xX9G1CIRjmQwNzFJyPMVi1rtPsArV7
	 cZKwbUe7UCxRLZpRPWLdMN0RPBF9QD2UsOqPvHUQPjvxN9OGS5lD6RMaZ03sXYDBkz
	 ugBqanPDUYeGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0BCD940E0B;
	Fri, 18 Dec 2026 19:06:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DC383F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 19:06:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D90B68237A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 19:06:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PoWuQpow8Vih for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 19:06:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 11E878236E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=WPeIQ+R1
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com
 [IPv6:2607:f8b0:4864:20::62a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 11E878236E
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 19:06:25 +0000 (UTC)
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f01f296937so19867585ad.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 11:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797620785; x=1798225585; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9KNajXaLql/gmBspV3MgzPyvZbr5CRcKA9Cf+j7p/Fs=;
 b=WPeIQ+R1TSlauqvrvEHhIIsvBTU7F3izlq3V2DD6DoibKWYa6Rw3t48F3HEXc1Zbsi
 3addhKMgmm5OKe0JaiCZUwxKgQRyp8npan1X0Eci5KhyEjm6bBfxRl6k0E+J/ftLJUKh
 24zxUFdIOhpJtTFqMlPxgNLlSo/uNZipM6GGPx1yZsPNXiBRiCF6TVTPjwFLeo03Uy1q
 y7pEtzIOtyxlwQvXVvh9dyDn5MVG7okkk5Yx1YaPjtG+war+GmT0GK1VYUOG8prxJH2J
 rjkB/skLP3UfvYMx88GFnVxWREfyV3qvGGWRlCuRQ6nTpVioa2/QEqQnwE2uOfkRX3xx
 9uSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797620785; x=1798225585;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9KNajXaLql/gmBspV3MgzPyvZbr5CRcKA9Cf+j7p/Fs=;
 b=QR6Rkv0dOPTgjMp/gh6JMbX/D+2FBty4DsS7q846R5fbvB3EeKIbQ6rIDenN80JtML
 rEe5hEwvtp2vtFyCBRDbH0DAerjjcScjvbDZot27vpLqw+wLnuZP8i1Q155imxKHalRV
 CwdO8WJ4CvsQKqaNOq+JpRZazyaGV6VYuDmgId+6jIBvrxx8ekzAJm1Mt1dttSfS6pct
 athv7oqNixXMZQpDJ23GAKMbFS7Jf9tsL3c/Ik3Lugvhpag9nzqXYHqOckf4YT0zmOcG
 /itwVsqVY8FmsSElouKyUSSmtfw2dSNMR0BjthtA72IrgkzVqqaCaugMvwpHgN/Ptlf7
 tCTw==
X-Forwarded-Encrypted: i=1;
 AL+hErFhLpCtrwPpJVKt6h2Wp97V8LVkHiTOAnrOr2r2kCvvbWrJrtEmUz4/6izmy6aQMirbpKzo+XLEgnPple5wWbY=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFaLs22UmB9ukia65g162TOK9g4/EoPqOH0I/euhRE6kBIWVacV
 rxHk1E86qUDHt3PHV2Oyt3v4ZYAS4/AP4ZPTZfrHYB8Th0lzps8L4D9m1JrMt75/Ycw=
X-Gm-Gg: AZFdTZc5An4AO5TY/eP2UhmvOdVqdlciibXcIZGdHFH8kiYxdWeAbQtpdow5XOUg75N
 5ph28/vvS8dLx5QBCymnece/HAtuqVL88vE2u7lVVgDcpLj3N07QXSZnZc+/4Nh13yUwr5gOi/D
 4eM2M6t4XPNPwGH0hEH9lqCeQcZTghHofM3ZOHpEEWPvJ1IPzcJJ+jIbFlBjoWHRxxI0mE7EacX
 tVV+o87eF0vc1EuiwbpVB7qCAosQu/OU9qsi2OAJPd7+9KlaJSgQf0+ofZS8fd6gw8LDB22dVsa
 OeGibq6CCuWdp6JpCbcZvoI5iwr3sLh0UzxDVk+V7mTsIKyNODAYkf3z1RSD5pdgqafyniHqY/I
 orma4lRnxTad/TASLOfxc5pOJg47J2t83DrrmQn3CPkNh5R22CKti2s5bRGjd9R1j21PIy/Xyt7
 ecVHwUKVhi5b/K2NoCg+RLaiI5Nt3IkhwsBgVT6xaCs0JOrmuOVAyDZe9pc0bqjAr1mZ4YwqMgQ
 ndxdrjU+OZSbUR74oD+ZMipv7F6jgowHJKmBMp6cAntWsEFYrF8kPofdUHM82SlxHlzofMw+LAo
 hdAyfXI30bz+RSkCNNjJ71AV+6zoTJcX+2O9mH9AheC3Sc/oLn7bqNZDLqomZtivlLJa8wgikhf
 zbd9FRTAjsUzQog==
X-Received: by 2002:a17:903:1848:b0:2f0:340d:ddb1 with SMTP id
 d9443c01a7336-2f56b51cdaemr27702945ad.13.1797620785026; 
 Fri, 18 Dec 2026 11:06:25 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm28061565ad.22.2026.12.18.11.06.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:06:24 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: fourier.thomas@gmail.com
Cc: aleksander.lobakin@intel.com, andrew+netdev@lunn.ch,
 anthony.l.nguyen@intel.com, ast@kernel.org, bpf@vger.kernel.org,
 daniel@iogearbox.net, davem@davemloft.net, edumazet@kernel.org,
 hawk@kernel.org, intel-wired-lan@lists.osuosl.org,
 jacob.e.keller@intel.com, john.fastabend@gmail.com, kuba@kernel.org,
 maciej.fijalkowski@intel.com, michal.kubiak@intel.com,
 netdev@vger.kernel.org, pabeni@redhat.com, przemyslaw.kitszel@intel.com,
 sdf@fomichev.me
Subject: Re: [PATCH net] ice: unmap the fragments of redirected XDP frames
Date: Fri, 18 Dec 2026 12:06:17 -0700
Message-ID: <20261218190616.53408-2-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218102918.88855-1-fourier.thomas@gmail.com>
References: <20261218102918.88855-1-fourier.thomas@gmail.com>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:29:16 +0100, Thomas Fourier wrote:
> The fragments of the frames sent by ice_xdp_xmit() are mapped with
> dma_map_single() and marked ICE_TX_BUF_FRAG, but ice_clean_xdp_tx_buf()
> only unmaps the ICE_TX_BUF_XDP_XMIT buffers, i.e. the head. Possible DMA
> mapping leak in ice_clean_xdp_tx_buf().

Confirmed: fixes mapping leaks on an E810 with 9014-byte frames through a
devmap.

Tested-by: Graeme Smecher <gsmecher@t0.technology>
