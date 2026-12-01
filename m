Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8024E606A68F
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 00:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ccx270yC;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=06obWx+c
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63541607F6;
	Tue,  1 Dec 2026 00:35:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g_KEEpW2P7iw; Tue,  1 Dec 2026 00:35:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D2D9C607EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796085327;
	b=iEFmYW8lFahqjTxFk0S734BI0JCFtXxNufIGjaagyHKpqeiggiQ2ZF+24J4G3GP8x0xW
	 T74dXYb2oRZuXVRpIsY43CoBDUkqpk/V+WT2Q54lLZJoS3h5nGuzojBZEaTrW3hR4MrKO
	 61ahEGD12VaJ1u09h/quwpVjDuiuD9ij0YBRglTmPvjG0VwwN/91yqxHnEggj2BtJZnvT
	 burCg4j2+/JSM9Wzu0gK5Trw1xgPQDhoQcGHU0jqTPL76uDrzAdSFF4gH5JL6iTieQtz9
	 +29VbceXE2rz3LpY3ZndNV2oiNRxtIbokg/AnXT0ltldq0CLQqVoAyUMPmWiTJHWL0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796085327;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=FUQxDbh9Ia+vKi0brWf+mzkQWx/+aKTi8otapb+oK0Y=;
	b=BM8gm2Bz9KVtoqIruRNyHrtUqOXfjbGlscnrl43fBLSw2rDIcn/arlqhw04NCTZW5Zx4
	 R3SLCwvRMHjlLUZLYduX40lcm98BQwhNZRRvbnG1muYnN0DPBNnHvzt6IjJKB3h5YTFvr
	 NtHh42REmP/+Tiw+8u7vSqSSdzven+fN3QymCHDPQQMOEkG2Qg8HidYIu5iIXzHjEkSPV
	 3Hg6rkr+pHU99U7Rm1f0KGMdrysvQNQTz9jrnQ9qaY/kVRYRzPdXPG6xLlIiJ6Jc5IG3e
	 E0sK2G+LwfIrJt8QG/rVC5FGYDIInW8i7+TfLUX19VwgxsjQmmwRk8szk5GF0s/jImA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=06obWx+c;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796085327;
	bh=FUQxDbh9Ia+vKi0brWf+mzkQWx/+aKTi8otapb+oK0Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ccx270yCCflfHwrDi0gGTsBdwGWXzJjgOkUfqES4RiILsNBzkcAte4HwWE/+9D9/O
	 4L4H4ioWlPrmZoVTXV1Toc2YOR/2AqZQurXqAcksU2nmE4WeKje4TQ4G/4cBBBFWI4
	 MsvXRonR6/rRlm5RPxqRhU8+fRc+OFK24S3UHrgxZ/NmsSWqACgXlithA2TApRnIOZ
	 JjDh5dSU6wJhrqpi6fDMX29TaAt6UEUgx53iuiBUG2l/iEhucQYrnpF1PjPZFirv67
	 S9/WG4TWQ+caVg5BNZlgDXHgm5NTkL0wQ0XhU7pZIgcNfhI9sRbjcJ4l8U4lb8j8Pr
	 Y775nwGO7m+2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D2D9C607EC;
	Tue,  1 Dec 2026 00:35:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 595C849E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3F931607F6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8dyZZ_FAq7gA for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 00:35:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6C1B6607F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::107"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::107; helo=mout-b-107.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=06obWx+c
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org
 [IPv6:2001:67c:2050:102:465::107])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6C1B6607F3
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:25 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jdhkL2GT6z3xXq;
 Tue, 01 Dec 2026 01:35:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796085322;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FUQxDbh9Ia+vKi0brWf+mzkQWx/+aKTi8otapb+oK0Y=;
 b=06obWx+cwmg46uvGgbtw8vXiPEful06YD7GF8Pc7pZQtfX/H+5J4O0Bc9q84qU28gquOgx
 6MRrKmakaLcqq8JwT/JENZLrHPiQA2kkG4ONZ8qJVaubdNk6NQsxbfy36vDcfEuXK9zJIo
 0WQpzaDPXx6khmtPSbq3jFdv7NjDuNqxkNcF1wZxZVlAc105yD3FIvwifpiqaRgg0UDgj5
 sK61aLKI1km1FJBVvPHKH+yIn+IIqP0WHT3bX3qHpC4HSgHLosHn00ZZaI0uPNtAiaHC7W
 c5pa+liliV2LZqQY2qvUjWUVaSbV6To1lyFPBX49/cFWzbAK2tgh7RYNLYqCJA==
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
Subject: Re: [RFC PATCH net-next 7/9] netdevsim: add a TX reference provider
 for AMT relay offload
Date: Tue,  1 Dec 2026 01:34:54 +0100
Message-ID: <20261201003458.3731956-8-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-8-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net>
 <20261107184437.2783174-8-omar@blockcast.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 4jdhkL2GT6z3xXq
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
> +	depends on AMT || AMT=3Dn=0D
=0D
> +ifneq ($(CONFIG_AMT),)=0D
> +netdevsim-objs +=3D amt.o=0D
> +endif=0D
=0D
Whenever CONFIG_AMT is set, this changes netdevsim for everyone:=0D
- netdevsim.ko links against amt.ko, so every netdevsim selftest loads=0D
  amt;=0D
- every PF port registers a provider and gets an amt/ debugfs=0D
  directory;=0D
- every device gains five devlink resources and an "amt" health=0D
  reporter, which changes the "devlink resource show" and health output=0D
  that existing tests see.=0D
=0D
Please make it opt-in, for example a per-device debugfs knob that=0D
creates the provider on demand (?)=0D
=0D
> +static u64 nsim_dev_amt_cmdq_occ_get(void *priv)=0D
> +{=0D
> +	return atomic_read(&((struct nsim_dev *)priv)->amt.cmdq);=0D
> +}=0D
=0D
Command-queue occupancy isn't a resource with a size. Also, these=0D
counters are per device while the tables they count are per port and=0D
per binding.=0D
=0D
The copies are built by amt_offload_encap_xmit(), i.e. by amt itself,=0D
so this provider validates the bookkeeping, not anything hardware would=0D
do (see 4/9).=0D
=0D
=0D
Regards,=0D
Antonio=0D
