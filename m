Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F992606A335
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 00:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4D1cWnBZ;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=b/wARj/o
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54867607F7;
	Tue,  1 Dec 2026 00:35:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kSM8Oe-n1ZGE; Tue,  1 Dec 2026 00:35:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C14BB607D4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796085332;
	b=o0EywgznLZaL/6jp2TZ2V4FSUQKMZYXwJCOs6Xkx8y3Dhsrw9TEtkluyCP1hbIPG8qj1
	 PHkDGP0NH41J/47i9pgQN/OZKKOkneJXVJJN/OcEWl851Afn02edslnw1ST5uDIJOBBle
	 uFW0OtldIkEHGdzHjbjmjv5kXsqAJr4JmzGl5OtdjKqDFv16dAgrq5CCQm+0Rvq4ScfaM
	 GHdQqfIWry40ad54t7lSiSSw358uQadwXGjuvpxLzpV7dNYiRsAHJT8UNNHl6cNrKLFpK
	 tTUAHsF11h6iZFlkmLlGYDp2t+roDAvI04rmjevyGYsX4LPdcKGpvGW16DRGppVNpeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796085332;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=+PojH85xrNjMuK74jWlt0hHbzZkzJMOJnISP2yBQbl8=;
	b=L3moVHLZhj1K8d69CsN9x9Rpt9A3bKhyE5V4NbhmxE8y4VgoNEGFgmLbpaZpTRgbPSnq
	 tlBZ+U6gxJULmqqf/ntFnfPH5zIhrYh8X+Xg7PKe520x43OpiNyYvhgJN4SV/32dccaFY
	 UVeTltZBttmYKUHsT6/5LF0ORAqY5gGLv2r7XWfj8w5WWEg9WFg6aEVbX05bJHFVySoHL
	 dwLRXbdKDwAArqM5tYR7wIvL+yqW4a7zv7xl75HshUmTcj0bP0/PFgWFAyoiKnUoG/E8r
	 Ubp8ZjrlqnoBftPHMwNm9x2nVT0bwUzjJXK5EOLRBE7rV5o8iWb2kdoNOk0f3m8zlNw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="b/wARj/o";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796085332;
	bh=+PojH85xrNjMuK74jWlt0hHbzZkzJMOJnISP2yBQbl8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=4D1cWnBZ0qqsASjnGmq4dFGjz1VtoxE6UvbNj+P0F1/39Ind2gnYwhsefimO3hOZr
	 JXI6hvWtIqV49yO7g3fP+0y+sPjRMS80oxfWQOvtrDqV8fw6CSIq8YtEj5/q/rw5OL
	 uTqRx1ZHiD05Q9vzsh4gOOGNGDcP93DHVDR+SpCvg1RxLj890t/43UUWQFr7kZybAd
	 8yMRiOlvE/SYOOoSWBCsMfEChTaaTvu7ez+OIF6k99SUcaNkTp+FA6+3Gw/S/fCVll
	 e3SNMK+xq2VueFPK7k1keu7iQaQagR6TBoV8XAlzKE19adlPendDJpkM+eI4vKH5t6
	 9Xj51os+lOuVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C14BB607D4;
	Tue,  1 Dec 2026 00:35:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A346373
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5C450607D4
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WsCdr-NrxjFs for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 00:35:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 53FA860730
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::201; helo=mout-b-201.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=b/wARj/o
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org
 [IPv6:2001:67c:2050:102:465::201])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 53FA860730
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:30 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jdhkR1kp6zLlxJ;
 Tue, 01 Dec 2026 01:35:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796085327;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+PojH85xrNjMuK74jWlt0hHbzZkzJMOJnISP2yBQbl8=;
 b=b/wARj/oBK/RZdcrnvRSE/lu+l057ZjcH8EJmx7TDwzKQAX0r72wY67LX36HdxbTmaeiQA
 BfPtqnWiAsNe/0H019q42LjmeTPNMoVuF/fLG0yRgyz5YhXWv7/oVsj3Z8phyESRN2slig
 kjFdaBcLy+qdKOZthdOpBhkGMNGPsO24OdQg7hgvQ444yIhbakPbIgS3gwFemdjiWQLodI
 1MRmeE+XJILfR8usVsUsoijlffTnFFYVPiQEhvrg33XN32dgDQJvz0DWFCM5w4YQW9v2Jf
 W2RD+8Oy+penScojd3mFN/Ep6Ue9I4jozPKE70829NPPWb9m/xYzS8NsK4dBOw==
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
Subject: Re: [RFC PATCH net-next 9/9] MAINTAINERS: amt: cover the offload
 header and netdevsim provider
Date: Tue,  1 Dec 2026 01:34:56 +0100
Message-ID: <20261201003458.3731956-10-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-10-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net>
 <20261107184437.2783174-10-omar@blockcast.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 4jdhkR1kp6zLlxJ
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
> +F:	drivers/net/netdevsim/amt.c=0D
> +F:	include/net/amt_offload.h=0D
=0D
Please fold each line into the patch that adds the file (1/9 and 7/9).=0D
checkpatch flags those patches, and the series is easier to bisect that=0D
way! :)=0D
=0D
Regards,=0D
Antonio=0D
