Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C3E606A68C
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=kM6n/2aY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkweaURG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4FEF6605DF;
	Sat,  2 Jan 2027 14:11:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S3-tK23qbW4P; Sat,  2 Jan 2027 14:11:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AEB2E605FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899107;
	b=IvAcRRjW8feaY5sUAhIPmLoDqncyEQJbkbaEnE+RZfTNYJ0GU3Bt9NXbcmBVJ3XrEAuo
	 piSFey1I/iyEhC7pYuOv32KrZKHlWIpP+ByNjrKOHuz3zAdBJrlb4eo/ggRseYKxuWkAA
	 r1of1zddEM1rfs4iVd0AffcAiqdetQQf9bvJTXX3i0m9pbDaGaY7kmMblK6G//c0wlL0O
	 ZpIUhRSPGrbj0E/o70oXcG+D1xSqiBx701XwIKLIImdQuvy6csrG5hnB3zsnVq5ZRMaWs
	 Kxa6x8UpglteWGFKGmTrkcQ4W1SdrwkXKD48TcrQj7S9rDwbtUOdJkHc7j4cdSEVi9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899107;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
	b=qUL8ZyOWPIW7d+p/wzemigxaHCDhJCzQcXyqCTxIqUovmk+9S85WK6cm2Fjm9Fw/PBLt
	 irXdLaZikMmtauGF2xPLpuitw+t/VEBEM4cTcWteRt5BzLEqBe/jdhm2DPGu/7oxf/OlU
	 VAwMrZ2v4I2hpD6CdpoZdX/BJYIFla7kVem8PmQJQiowtxbD1Wirp9WmtYNOxNwYUG3tq
	 U+xtmcu7AQU5aXi05yWgqcTkMgVppk6YBGhYVDn3r3LWrXVCBtbpxpk+U+4krpDtZ6Cnw
	 fcsB1pqeOXKYHgd6EXmvpq/B0r/oYW6a2wmoA1DpisReTa9FDEi8skr0eIcizJL01dA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899107;
	bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kM6n/2aYPiIorPn2AzyLXUmZNWDOL0MGNMd5ZFrHXzewKfPuwnosdiPgZ0vdzn8k2
	 bnJhRxITaNh9v7AnUoy+D3E0KccWStOV9UsFddeVJiNMC2kFz0TLs+GdoNpLSVcTfh
	 rej+reDqRjdgN7XfXCwWsKTU2iT/IZy6+d1KkYUdI43xctAzwaKY47wKOZ56s3/R9R
	 6fvZArudKZA7tUR44nNe2XpwXK8EzGIGvDqc14FNRjANaxdj8m87wbRO77Je+0y7TY
	 HxhzjQPQoknb6ULnnfzxFhiiKCxTntzRRe2C1vbCWW4TFH2pDwxI9hWwzfs8A4yHiH
	 ci/sLss/102bQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AEB2E605FA;
	Sat,  2 Jan 2027 14:11:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 83335106
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 20:08:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 807BA80B3C
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 20:08:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C6SlhcC0Nxbj for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 20:08:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AE5FB80843
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::735"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::735; helo=mail-qk1-x735.google.com;
 envelope-from=main.kalliope@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=XkweaURG
Received: from mail-qk1-x735.google.com (mail-qk1-x735.google.com
 [IPv6:2607:f8b0:4864:20::735])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AE5FB80843
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 20:08:45 +0000 (UTC)
Received: by mail-qk1-x735.google.com with SMTP id
 af79cd13be357-953020da262so1124464585a.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 12:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798661324; x=1799266124; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
 b=XkweaURG3Qo9sNcVJE9AB3+L+PKgVEVa2iPpTCGIbniOBl5PsYwM94ObgoN8j41geA
 o+sCfnD6CrGYGITplo3GXV2QoJYf9+n5J1dh7b3Gv4N/nAllDa2DcEWd+5cJcS9gf2p5
 ylP+ASkS+sGwCAMvyT2yLEP7HpNz+FppefTs9wVwBlVxZ39W6nukf5TfnYX1cCFsLwUf
 n261z8l4N9yzhlSdrdreklprjL8EEDBOoun2oJ/ZUIgeOp9f+hqFSF2/v+gPjjIwE0xX
 mtF/7KmOHc+QbIKRsh4hPqXt/6ChE2CnF+Dm8QGsWKdgBLwOAagMIhvgTWmeUT2y4uWS
 oXAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798661324; x=1799266124;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
 b=a5sjKjzlvJra0e2l95DSOw6Zgus2rbmd+RllFxWV9EpUBhuF+t+5VDPaEm5TqrciCS
 VA7OUzhZ95D1yNYbLLFap3KtBhd2lV4m2Htj/N6jEfiZ5yAPlpEJykg1QYJ+xcExCU9j
 bVRZp2E1coZKnSusVecJVTgrKXlUjZCdITXKS2QYo/7gXfgYgcfqdPw0pnxdTaciFxoc
 s76Aob016Il8HnCBwELoK5BF8PqPVJaGVCw3BXl3n/AdTpYm1/m1zJ8ZmwoR1aGh1z39
 IMtcikzVW4PhTTOr92Fwo7Tz/OSuxPbNvIjfxJFFo7sVTX9mzBALVyQ/p5cBHawfQTma
 Pg1g==
X-Forwarded-Encrypted: i=1;
 AL+hErFWORKX4BQA/4/mVct1rHLw0gEuAF63lQaDYJ18v0HkTZMC9zYpTUyr6l8cglcUHkfcVtApHswcOeCQwpANv0k=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFxX3ULY+UBVWAneWG+CX6K4Yuk3YzUx32T6F114sISUk3O3LZO
 KrHkRpasPs6pCtunezBW4GQS/MX9uqegTDBCc33uSA2bgzwMSACiYndd
X-Gm-Gg: AZFdTZeD6eIN0Pa6B3GY+NuTkiw0YyBA8Q3YMcMAZXtxyZ6kP1rNEWI57r45uy3sOJC
 bfvyXjPY4fWSv25N1ZafIyWHDPxymFIRiKFx9KdH/gBjD28v8jinzaxo/Z0hclKu0R0OJfSrXjI
 HxOzYyRswWA1XtFjqKhKTcEOwIH9s/ZQ4tCPBOgHEIM6unZfWu59g3nzMc4kkAC4I7F+SHZ/Ixk
 qYDsn4ErDJb2MmFySb1wCuE8Acofml/0HF1JcKP+M8JqnKyF+hwjS8Lho0J5z+1d9SrfXwYbJ7y
 rqzPL6IMim+Zs2HAH0f206p58qH8DVqlW9HXDQ7mGC45gEKEGOeUtVI9mTcKlRsJpes7D/Zlvx8
 3PpKcwqzGlcY+59xVuMVsW/ucE0Vm1nTci+G+/Ie3yzQ+oheN7A3FQvgOGNX6s0esuABifTnK9D
 CCAZAXC9pC4RMiNZKWloK0UxzRBtZt1y/O/QtZpA67iWlYScGnJUnYUJdKbAHvjSfS4GLDflOJK
 Z20eTpC4Ir1HZlZcZ1m4Hx91JUnflwDq8gv73nqTziWLYliXnZU8YM79pdh4HGbvU/o0IXFlshq
 grVWav10kVC6w5UnyDS0dEz14TcmkC8e6HfKiudgNBM2ew==
X-Received: by 2002:a05:620a:19a5:b0:949:72c3:def2 with SMTP id
 af79cd13be357-9562ba34380mr5250839285a.69.1798661324195; 
 Wed, 30 Dec 2026 12:08:44 -0800 (PST)
Received: from Turin ([187.15.141.74]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9582b99f58dsm1627154385a.43.2026.12.30.12.08.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 12:08:43 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
To: Tjerk Kusters <tkusters@aweta.nl>
Cc: Nicholas Dudar <main.kalliope@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Sven Auhagen <sven.auhagen@voleatech.de>,
 Richard Cochran <richardcochran@gmail.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Paul Moses <p@1g4.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH net v7 1/3] igb: do not let XDP frames span more than one
 Rx buffer
Date: Wed, 30 Dec 2026 15:08:36 -0500
Message-ID: <20261230200836.3699505-1-main.kalliope@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120-igb-rx-ts-fix-v7-1-63b03045978e@aweta.nl>
References: <20261120-igb-rx-ts-fix-v7-0-63b03045978e@aweta.nl>
 <20261120-igb-rx-ts-fix-v7-1-63b03045978e@aweta.nl>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 12:10:38 +0100, Tjerk Kusters wrote:
> Such frames span several descriptors. When the program does not return
> XDP_PASS for the first buffer, no skb is built, and igb_clean_rx_irq()
> handles the next buffer of the same frame as the start of a new frame:
> it runs the program on it and may pass it to the stack as a bogus frame
> made from the middle of the original payload.
>
> Limit the receive length to the configured maximum frame size while XDP
> is attached: in RLPML when no VFs are allocated, and in the PF pool's
> VMOLR otherwise, as RLPML then has to stay large for the VFs. Larger
> frames are dropped by the MAC.

I tested this patch on an I210 (8086:1533), as applied in dev-queue
(b4b8b9941870, same patch-id as v7 1/3), against its parent
(96dcdfac88b5), three runs each.

The port was passed to a KVM guest with vfio-pci and cabled to a second
I210 port, which sent the frames. In the guest: MTU 1600, no VFs, 4 KiB
pages, 3072-byte Rx buffers, Rx timestamping not enabled, and a native
XDP program without frags support that returns XDP_DROP for the first
buffer of a 4096-byte frame.

Without the patch, RLPML reads 9728 with XDP attached and the rest of
the frame is delivered as a separate frame, in all three runs. With the
patch, RLPML reads 1626 with XDP attached, the MAC drops the frame and
counts it in rx_long_length_errors, and nothing is delivered, in all
three runs. 1000-byte frames sent before and after the large one are
handled the same on both kernels.

The VMOLR path, rx-all, legacy-rx and the room for the timestamp header
were not exercised, and I did not test patches 2 and 3.

Claude Mythos 5.2 assisted with this test.

Tested-by: Nicholas Dudar <main.kalliope@gmail.com> # I210
