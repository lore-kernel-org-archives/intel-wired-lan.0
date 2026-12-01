Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11745606A68A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 00:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JiObwdSN;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=T6vvtH1S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E835760730;
	Tue,  1 Dec 2026 00:35:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h_1xdSIT3_js; Tue,  1 Dec 2026 00:35:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D5C2607E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796085322;
	b=eKttPRofW0HCkENxkovca6/9BBMdVRvjsWMQIA29LXHzLkeKRYVmjPD6Dw7CKYpy9sa2
	 k7zxFulDkm2U8pH7TGRlLXYUNZlC3WntIupWDzciadp6MXlOo/ZPHB0rqCd+wAUkaPVOI
	 izPMwM6FqUW/liUaSli7yLRGvX71NdcQlWJPhaPT+HHLWfDv+NHwCjwzQjSSIZ6rKi/Yg
	 fSq18Q5rtuRw2KCSqGme8PM5vQwdY6/RcLl5a8qHEjNYTrIeS4a+4sSmjDMSfpJcid3A9
	 n3uTY3FEWAo6do3mgZGZlVkUwdzVpoSDZP9J0Ty56mBGthrw7xCWCBRAVQW/xBchJLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796085322;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=b3x8TDvlHRDeTEyuy1sOFP6c9gCHTp5jrP5MFftbhBc=;
	b=HW2cRP/R+Nb/McXIz1oJAbVumGq3XApz5mxdk5xa6t88WHG66mUKox1ACvqi3NJg0qvN
	 0eSqF+MueugJyMUbGfwQ/ZlNzgVjtkuq0+g6H4g29P0yATppW5g76YcfyvLXyjnm1p2E+
	 0BlDAbZtyVNhZZkw3nT0L+c7lbus9L6plpU9w9//TyjknKVmIGYFyZCjTM2Oeo8xtzHmR
	 eB8/mBgyNqcL/buHk8M9Y5dX3HE+Lf7dulLSs/jQebmyfiUIpw1nT6BA1dBK25kHs6ZuS
	 26IJrvrefogA7ztEkw0OdGY17RNwzLB2qKMHtFPPJT51AoQlpkvl9GGKdWv7Q/rFzWA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=T6vvtH1S;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796085322;
	bh=b3x8TDvlHRDeTEyuy1sOFP6c9gCHTp5jrP5MFftbhBc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JiObwdSNqf0ELaGOEE4J//XLSnfuPQLr7+/NeLPrdFn1nAy7vvxyIqDB9brnpD1l0
	 O57j14flA/LQvl0TXurl7IRRlPyYFewsNX+wvdj51dUxeJuWOGKVIu3QcPfc5Xj3az
	 ZgX51Z7jKMpU2ZEUb0pHmSoKy84YA/JlspBgtSpivw7xWoR0lXlsXiEEuv01r6rG2/
	 FdtXNS6HymF9lYbXIRh5kX4iXzMPS1j7lmwVscxCc9x3PK6w+w9oFfZ31XYqdcHDjg
	 KJRxjRH5CGsYj/IWmagpspxx8TF9rTdxP3XYh6Kyc/fYUFqmyXoY+B03VcXzqnamVh
	 VWB3eADpAXOjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D5C2607E0;
	Tue,  1 Dec 2026 00:35:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BAB249E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 61E52607F3
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ySz6iu-OrlbN for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 00:35:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 14511607E0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::206"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::206; helo=mout-b-206.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=T6vvtH1S
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org
 [IPv6:2001:67c:2050:102:465::206])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 14511607E0
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:18 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jdhkC1LTKzSy;
 Tue, 01 Dec 2026 01:35:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796085315;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=b3x8TDvlHRDeTEyuy1sOFP6c9gCHTp5jrP5MFftbhBc=;
 b=T6vvtH1SMoH9VCwUVYX3YqiPu/ll3CnSHr6ifmLRKW4KMOKp5SB1aNV+L0fIJ+AK+De8cP
 gnEdTxhosjI+Gp+XQOLHdNH+O2kMr/qDs6P+JBaIYx5R4YsZxqLsRYs8LGxLtL11vkehWB
 xGL8wsN+OGgz0FW5fkDybnVkpw9QMjh9Ak6Ojf56wZ7xT54fh9Nixq0CM0Eucgf6yf2Gj9
 lks6OskjwniAi58atuBkPzrT/fDh5aPlve5e8I7wfdEt9uOtgcVnio+q+RzyCo3U/cT6Jb
 psfOmVfwpAXeloCjaJkbLAHXFzfPAolLiihUeDNRXFg/26lhjLNVVhPVG7+4SQ==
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
Subject: Re: [RFC PATCH net-next 4/9] amt: offload TX handoff,
 ingress punt rule and counters
Date: Tue,  1 Dec 2026 01:34:51 +0100
Message-ID: <20261201003458.3731956-5-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-5-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net>
 <20261107184437.2783174-5-omar@blockcast.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 4jdhkC1LTKzSy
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
> +	if (b->path =3D=3D AMT_OFFLOAD_PATH_INGRESS) {=0D
> +		amt_offload_count(amt, AMT_OFFLOAD_CNT_PUNT_DROPPED);=0D
> +		consume_skb(skb);=0D
> +		gone =3D true;=0D
> +		goto out;=0D
> +	}=0D
=0D
amt can't tell a punted copy from a packet legitimately routed to the=0D
relay. Traffic for the group that never crossed the hardware, from=0D
another NIC or a local sender, is dropped here and the only trace is=0D
punt_dropped. In addition, on ingress a leave doesn't clear hw_active,=0D
so a departed gateway keeps receiving until the recommit.=0D
No provider implements this path; so I presume it can be dropped from=0D
this series.=0D
=0D
> +	res =3D b->ops->xmit(&b->pub, g->hw, skb, READ_ONCE(g->hw_gen));=0D
> +	switch (res) {=0D
> +	case AMT_OFFLOAD_CONSUMED:=0D
> +		gone =3D true;=0D
> +		break;=0D
=0D
With a hardware provider, consumed traffic never shows up in the=0D
relay's counters: ip -s link stays flat, and ops->stats is never called.=0D
netdevsim hides this because its copies go back through amt_udp_xmit().=0D
IFLA_STATS_LINK_OFFLOAD_XSTATS is probably the place for these counters.=0D
=0D
A leave withdraws the group to software at once, but a join keeps=0D
serving the old committed set until the reconciler recommits. A new=0D
gateway therefore gets nothing for as long as the reconciler is behind,=0D
which is unbounded under a backlog or a reset loop. Software would have=0D
served it from the next packet. Withdrawing around every commit (see=0D
1/9) fixes this.=0D
=0D
> +EXPORT_SYMBOL_GPL(amt_offload_encap_xmit);=0D
=0D
This is exported only so that netdevsim can reuse amt's own encap. The=0D
reference provider therefore runs amt's code, and the "byte-identical to=0D
software" check is circular.=0D
=0D
> +	default:=0D
> +		WARN_ONCE(1, "amt: offload xmit returned %d\n", res);=0D
> +		break;=0D
=0D
After an unknown return value the skb's ownership is unknown, yet the=0D
code falls back to software and uses it. Treat it as consumed, or make=0D
the contract leave no third option. What do you think?=0D
=0D
Regards,=0D
Antonio=0D
