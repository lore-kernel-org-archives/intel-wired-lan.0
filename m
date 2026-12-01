Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C797606A6BC
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 00:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qF+OLkbt;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=y+NI6ERL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4DE2C80F6B;
	Tue,  1 Dec 2026 00:35:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WvC_yt_AxwRK; Tue,  1 Dec 2026 00:35:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A8F5680F58
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796085331;
	b=EB859bNQRJR1SfJUpAchWGwPSfn6HrEk5owNfVv+vub3YggaQ4SojcfursaEFciHnzjp
	 1UtpWDBoIYO0Fv7b7VtKGYCYXakowutJn/gLozTStOf8BiSsr12M10UEkkJnMmDau3cBu
	 VdviB2mUdZB1WNqmX4VJjZCQfB27DP8CiWS+WICk2nvXMKk0PZ0raSB+w06BbRe35GhxD
	 w0zivI5N+6MMN7fBU7So8fXLRDfavpi9Um+M/yshxiphRxz74O2I9FcCXefkbmMONeXpb
	 rZbz6iOgSosR46H738wRFlpRsQf22zA/Eo5qqadyy8F86o9iW9Z+R6hHFYan517LgpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796085331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ibPF/ZpfPa32tKpCJSSnp+snGeIoJDrY+innaxVm7Hc=;
	b=sYSzprwj/SsnocbgGkgyW6yiTvZytQ2Q9QXnViUJXo14RdFWkbW3v7uakAXGsb3DwzjT
	 0TeQVkkOyWXkeqygkJtcviNuJc8tbZiuFao66kSwF/BNKePG0mvsRNPbDNJCgnR3ywFnI
	 sZ3O6RZoT3ahdJ/Lt5Ii3LDjpGuVdRSChT+9USVrKyOX8V8T2mVQzEhiQ9ReXisJJJitR
	 Jgr0KVx3fCd81qUPgIL2LVy7voCUnd+2fTgBDQp7wUe6Ty/EPPm5yGsXS5J6pVHfTn9Vh
	 J+U/U/wxvEuwoVQ0gIKFgzkE3m9PTqb69CiBNJYbSButbxu5bDwIv/3qJhqeD6ldVyQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796085331;
	bh=ibPF/ZpfPa32tKpCJSSnp+snGeIoJDrY+innaxVm7Hc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qF+OLkbtXuGOoBv17sC8x+KmMbx9eTaYCVbdQtEx2NhjGbnhNaF2GhduWegNrVaDo
	 L7SyabbIzW1fNr3P45fi9BBGKjXxfp2ue1NL0a91SJRtnGVtoM/JGZclkAzHHxAIA3
	 4dZOb47gS1QovbMIqQ9w8CyRdw55Uf+H7Y5qtu/x5Gy0ia12aoXWP9RpcNkpSjiSya
	 ONR/t/9MByY5EPa0Ijm7o0GFy6R3V+c+qZQvmE8k7zu2MIFJxN59A7Y8PGJMtIa23i
	 3J33xPilDAGeFIoRXUhsB92sVOUeSk4srqHtr7/Ue+MbhEE1k34/emAzYCdmPN3PaH
	 m0nKh0P4QPe5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A8F5680F58;
	Tue,  1 Dec 2026 00:35:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F359C373
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E58344009D
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A12Rf4kOyrfe for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 00:35:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3DC0A40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::110"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::110; helo=mout-b-110.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=y+NI6ERL
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org
 [IPv6:2001:67c:2050:102:465::110])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3DC0A40079
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:27 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jdhkP0989zNlRB;
 Tue, 01 Dec 2026 01:35:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796085325;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ibPF/ZpfPa32tKpCJSSnp+snGeIoJDrY+innaxVm7Hc=;
 b=y+NI6ERL1vHaafdxe1StyDE50ZXmJ0dcDI+gF9GKOH30HY7boMo6r9gl7lHiE4JLnNatsy
 YFhPDWfoK5SeYp4WI10c7wmIaP6Q+ByPBH+GgQpGo3UD2x2bq7DMhzMdchehm8XwjudtYq
 Z8SkSLVzkhGIePiizqMNjNf0sbazgmffk5PL7X8qQY639S9fV/aPQqTg+j2riV57/j+d0F
 88cLFSASNCHN08my9GdtrNkhYkvOHWlyaWING9Zpg3Oij5VRpoB+2FT8r+APIZBiZrzOBk
 BSTeTGxjxF/KZ3o8OOY1htE7MFmrtpfNbWqEoeOK9Qtuq67YgxwuzQVKYAxBXQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: Omar Ramadan <omar@blockcast.net>
Cc: Antonio Quartulli <antonio@mandelbit.com>, Taehee Yoo <ap420073@gmail.com>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, michael.chan@broadcom.com,
 pavan.chebbi@broadcom.com, saeedm@nvidia.com, leon@kernel.org,
 tariqt@nvidia.com, mbloch@nvidia.com, brett.creeley@amd.com,
 sgoutham@marvell.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org,
 Ido Schimmel <idosch@nvidia.com>, Satish Kharat <satishkh@cisco.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-hardening@vger.kernel.org
Subject: Re: [RFC PATCH net-next 8/9] selftests: net: add amt_offload.sh for
 AMT relay offload
Date: Tue,  1 Dec 2026 01:34:55 +0100
Message-ID: <20261201003458.3731956-9-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-9-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net>
 <20261107184437.2783174-9-omar@blockcast.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 4jdhkP0989zNlRB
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 07, 2026 at 06:44:28PM +0000, Omar Ramadan wrote:=0D
> +ip link help amt 2>&1 | grep -q 'offload OFFLOAD' ||=0D
> +	skip "ip lacks IFLA_AMT_OFFLOAD_MODE (iproute2 amt offload patch)"=0D
=0D
Until the iproute2 patch is merged, this test skips on every CI, so it=0D
adds no coverage upstream. With amt described in rt-link.yaml (see=0D
5/9), the test can create the relay through YNL instead, as other net=0D
selftests do via lib/py/ynl.py, and run everywhere.=0D
=0D
> +readonly TMP=3D$(mktemp -d)=0D
=0D
The root, tool, iproute2 and netdevsim checks all call skip() before=0D
"trap cleanup EXIT" is installed, so every skip leaks this directory.=0D
Install the trap first.=0D
=0D
Case 11 needs "amt: tear down every amt device on an unregistering=0D
lower", which is not part of this series. On the series alone it trips=0D
the upper-device WARN, as your cover letter says.=0D
=0D
The script sources lib.sh but uses none of it. Please use setup_ns,=0D
cleanup_ns, log_test and slowwait/busywait instead of the local=0D
equivalents and mktemp -u namespace names.=0D
=0D
Other points:=0D
- Scanning the global dmesg after a "sleep 1" is racy under parallel=0D
  runs, and NIPA already checks for splats.=0D
- Case 8 waits out a full GMI, about five minutes, and the whole run=0D
  takes 6-7 minutes.=0D
- Exact packet-count equalities and fixed sleeps between phases will=0D
  flake on debug kernels.=0D
- The three Python helpers embedded as heredocs would be easier to=0D
  review as files.=0D
- The test depends on netdevsim, so it belongs in=0D
  tools/testing/selftests/drivers/net/netdevsim/.=0D
=0D
Regards,=0D
Antonio=0D
