Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1339606A6A0
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 22:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hfLCoeig;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wn04PyRo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 954A160AC0;
	Tue,  8 Dec 2026 22:22:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ld_DxnFf9BaE; Tue,  8 Dec 2026 22:22:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ADBA760AFB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796768573;
	b=H7VAePQv/Wqbdz218veiHslLceed5O+849q9cdLL+vina5SSdb91cILX9B1Owpo71c0/
	 ZvtB9rCNDf6/dAEmedClohjgqQ6fQk13Z53vMc/lpUFmVJ/5gOlaB6Ay+BixF6hdnRKkV
	 sTsZGCTRcY21V5l51Xa2+cHTLlqeBeh+sBCfEIqBdTnyzpMzNr/oT5t3v1F7r2U90PIhY
	 29jQMDifFR68rk4VDh9eHvbmWu996W7VdA9JEMv9gccDy0A7XINxsyBxeSJcnHJHRNXyh
	 i4CqlsdHOhXsvVzSgPmWAcufk5ZlTquwo9TTVuTlZl+JMr2X59yu8emkEVyJP50zNiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796768573;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=kAT5uXBMj8Rq0uVwTsqzITNavDCXTlQMVI5BB5LYClk=;
	b=W1OWMExuZ25Wk7WmQ53FSjB9EqqUu5di7LxoVHx63BFbKMbvQrU5Ra9sB0Jp19wDSqfg
	 PhiZ7GbtI9Yyh0Q8vqLUD5DkBJhM7xMyvaKXdbl7Flo1oOx7jEHuUxpUmDHUtUKg3qOY7
	 rKi1oMUFBDZGCy3YQPotgYKh/Q791s97PxfMxI98saI/jDgP+E1nbR5MDXM+TLflTBDFf
	 qfVzY6RWLWOOLWDlT58gN+N4E4TwHsHPQ8t44vbiDz9pAGfQYCUafawLT1dH4YLz4JRzg
	 uau5n+qtODD6udZwZHLeKtiAo5LMx7GZt6Yj3lIts62kfxCf5mk6ksRBBSOsr319rjw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796768573;
	bh=kAT5uXBMj8Rq0uVwTsqzITNavDCXTlQMVI5BB5LYClk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hfLCoeignxJlxabpyooC+8no3F4QhA0VekizahELv60odBE0g49Ta5RtgylJy8bmY
	 aLeKgM+h0FBPr4iI7VM+x4ZRl7jxn5IvE5STAx6e8Fci36RZu4v2PJ77iqLpVbf18L
	 tbF4OqH/ktoNIkkbiVetoCTVTUmgY88FKL1apSrMiwKF0bw47efCitu3YVpbXNMhLs
	 kjcl2J4bTQr4HevniUS8tXYsC/sm9eoxVvfcMDabPRT9lekplBF3F4yEMciNK7fY2J
	 zL1sRu0wkIHxCXNxiVZo+cPJacVxdJEOBy1ZUbk538NH/zb5/PVuVqlXlt4VGIwpiB
	 bMmMGmhvOOfdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADBA760AFB;
	Tue,  8 Dec 2026 22:22:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6199D1C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 47B79400E7
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ENlDOJPD0hnz for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 22:22:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5C1AA4005E
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Wn04PyRo
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5C1AA4005E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 22:22:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0639E61E02;
 Tue,  8 Dec 2026 22:22:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23CC01F00A14;
 Tue,  8 Dec 2026 22:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796768569;
 bh=kAT5uXBMj8Rq0uVwTsqzITNavDCXTlQMVI5BB5LYClk=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=Wn04PyRo2UJHi+hj9iYsVuQ/CLxHoeshUR2br0EqVdvA/gI9MwDasb3aITr6h3RT4
 bxmdCHPnxhOK2yGS5fqoDBQwTVQmRLSliHYmRmcVyEyr5C/n5aFmtboZYOsJMIx1cc
 wI7st82JH8HVqvo9EBawgnmrb5deEwQCoro/y5O7oKIipHvRi4aoAsvb19Lneur/RL
 JiuFGp/Atw6S6BuTWseBeluPB21fZoE6TkAwudU4rvAvnlSRX489kOSUIHptQm0Bwm
 NlHFxzevrtrDgJYG6bwOdouN8y6k6vQ7LrR8KTDDcrCLJrnqNLu8dISE/tiu6pNPhZ
 eXGUcEfMqMuxQ==
Subject: Re: [PATCH net v2 10/10] ice: fix unsigned stat widths
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 henry.w.tieman@intel.com, anirudh.venkataramanan@intel.com,
 michal.swiatkowski@linux.intel.com, jbrandeb@kernel.org,
 preethi.banala@intel.com, kiran.patil@intel.com, dan.nowlin@intel.com,
 stephen@networkplumber.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, alexander.nowlin@intel.com, 
 aleksandr.loktionov@intel.com, ivecera@redhat.com
Date: Tue, 08 Dec 2026 22:22:47 +0000
Message-ID: <179676856765.3148.11442989339714218933@kernel.org>
In-Reply-To: <20261207102028.1027184-11-poros@redhat.com>
References: <20261207102028.1027184-11-poros@redhat.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch makes vsi->tx_restart, vsi->tx_busy,
  vsi->rx_buf_failed and vsi->rx_page_failed u64…

--

ice: fix unsigned stat widths

This commit changes tx_restart, tx_busy, rx_buf_failed and rx_page_failed
in struct ice_vsi from u32 to u64. ice_update_vsi_ring_stats() fills them
with sums of 64-bit per-ring counters, and before this change the
ethtool statistics wrapped at 2^32.

> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
> index 432da05c48c08..a14e290ef27af 100644
> --- a/drivers/net/ethernet/intel/ice/ice.h
> +++ b/drivers/net/ethernet/intel/ice/ice.h
> @@ -345,10 +345,10 @@ struct ice_vsi {
>  	u64 tx_linearize;
>  	DECLARE_BITMAP(state, ICE_VSI_STATE_NBITS);
>  	unsigned int current_netdev_flags;
> -	u32 tx_restart;
> -	u32 tx_busy;
> -	u32 rx_buf_failed;
> -	u32 rx_page_failed;
> +	u64 tx_restart;
> +	u64 tx_busy;
> +	u64 rx_buf_failed;
> +	u64 rx_page_failed;

[Severity: Low]
Can these widened fields be torn on 32-bit builds?

ICE in Kconfig does not depend on 64BIT, and ice_osdep.h has a
CONFIG_64BIT-off branch. On 32-bit, a u64 load or store is done as two
32-bit accesses. The fields are still written and read with no
u64_stats_sync, seqcount or lock.

The writer is ice_update_vsi_ring_stats(), which does plain stores after
rcu_read_unlock():

drivers/net/ethernet/intel/ice/ice_main.c:ice_update_vsi_ring_stats() {
    ...
	rcu_read_unlock();

	/* Save non-netdev (extended) stats */
	vsi->tx_restart = tx_stats.tx_restart_q;
	vsi->tx_busy = tx_stats.tx_busy;
	vsi->tx_linearize = tx_stats.tx_linearize;
	vsi->rx_buf_failed = rx_stats.rx_buf_failed;
	vsi->rx_page_failed = rx_stats.rx_page_failed;
    ...
}

Three paths reach this function, and they can run at the same time:

  ice_watchdog_subtask()->ice_update_vsi_stats(), from the service task
  __ice_get_ethtool_stats()->ice_update_vsi_stats(), under rtnl
  ice_get_stats64(), which can be called without rtnl (/proc/net/dev)

The reader is __ice_get_ethtool_stats(). Since sizeof_stat is now
sizeof(u64), it takes the u64 branch:

drivers/net/ethernet/intel/ice/ice_ethtool.c:__ice_get_ethtool_stats() {
    ...
	for (j = 0; j < ICE_VSI_STATS_LEN; j++) {
		p = (char *)vsi + ice_gstrings_vsi_stats[j].stat_offset;
		data[i++] = (ice_gstrings_vsi_stats[j].sizeof_stat ==
			     sizeof(u64)) ? *(u64 *)p : *(u32 *)p;
	}
    ...
}

When a sum carries into the high word, a reader could combine the low
half of one value with the high half of another. Two writers could also
interleave their half-stores and leave a mixed value in the field until
the next update.

The effect is limited to a briefly wrong sample of tx_restart, tx_busy,
rx_alloc_fail or rx_pg_alloc_fail. The neighbouring tx_linearize,
eth_stats and net_stats fields already use the same unsynchronized u64
pattern, and i40e does the same after commit 3b8428b84539. So this
follows existing practice and does not need to block the patch.

Would it be worth converting these counters to u64_stats_sync in a later
change?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207102028.1027184-1-poros%40redhat.com
