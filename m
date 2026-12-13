Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFC2606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sun, 13 Dec 2026 15:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gsie4nT7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDfpguYv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BABD180D16;
	Sun, 13 Dec 2026 15:18:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZfvwjdJif9rD; Sun, 13 Dec 2026 15:18:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E649980D7C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797175091;
	b=oxEIBFokwza5QfrRpxTci60Zv9Vfl5lRW7Vrv4tOSVSNR0FfjRGcQ2h9jpEad+O74uNL
	 llTi8F2gZHC6XxxEfcyvOo+odS7CitMPYZ57LhmKci7IfxdUQzOWM1/YliasuCP3VdF7Q
	 lXU1mdU/KRbOur6cldWFn01WiCTzc0E27iFfScJ3VrKB5VJ/vDEuVr9svY4aN4a+aB+3e
	 aqDLfyj74iSZ1HWMGHE15qM5Cjp6V4o0PLaiEy0uLaLCFmn6PbXZ06AE9jVKGO3gZBabB
	 jRmNcOI83JsgPqEYrLFZnnsNgkT6I1oG5iF/GQf2WirJLbF4A5lim3sM6lB9FqAwNcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tM8gshtGiG0h29bKuOecvFvHRIAFb1bINBwqWJjyOhQ=;
	b=XfYlUVM3MOPGRMKh1wJ/Tlq8Sh02nRJ8ephfT7tcX+2hx5DyAKJ2WH3gvEB7PAm7jT57
	 RoD0ajqE9TEgU4OUaQK0EzMxQaPcYoCde/HbQb3+T3U0TvrN+MhxPDOigJzGrvbPT9lxd
	 oXqnbZyXAoLPEphbi/AoVMJ0UUaLS5A2GRcNficKOxr6HFGgT/K2PHK75/ZbfJsHLzbxq
	 3XobBjKWrJGA66xBmOYsf0CSVWW95HUDeUFsBz0SoUQgVakllDWYLrXc2e6KLw0Bx6OJ9
	 ZzlvPZfCflhk1azdIjb9x7yXZZFAJKaXeQVCsTM4tWKQwfd6rgXeqfKveulEJS+bOVg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797175090;
	bh=tM8gshtGiG0h29bKuOecvFvHRIAFb1bINBwqWJjyOhQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gsie4nT7npsTgMOuU8MXQz7WCDcsMiyPvDUz+ua2FEUVgwXLwYCUXVdcd/ajZuKpC
	 VndIsSW3I+RKhp7DdOvnhW6r3G9RYMzFO4y2Q7ejfBFkJa2XL+GVeXTs6iLGEJrlBW
	 0062LnVaA5ek0zLMEQqvFpcWCTCbY17XojXRar/QOaVS20LtIstMPPUD+cb2UJ7BWd
	 A3wLS7+sNNpBNogE/KY7gaKkPov3tonI16FK/6Sy79Hik7GnEghHNE/WVYU4xeoq89
	 iUmrOCjDgr8czoXtdSbW6oS2H7Gx84ZsCYXw/lUDRGfaZteFmDfwTvl7rc8fyMXW/W
	 /H5GHlie/Q1fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E649980D7C;
	Sun, 13 Dec 2026 15:18:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B418E25E
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A5C0640087
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H7qtQW9En_zs for <intel-wired-lan@lists.osuosl.org>;
 Sun, 13 Dec 2026 15:18:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C88CB40070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=QDfpguYv
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C88CB40070
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 15:18:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2178543B19;
 Sun, 13 Dec 2026 15:18:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 882271F0156F;
 Sun, 13 Dec 2026 15:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797175087;
 bh=tM8gshtGiG0h29bKuOecvFvHRIAFb1bINBwqWJjyOhQ=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=QDfpguYvDF1x8m4laPFKlKfbAHHEiZsNbxRO0hMcMfOUc/QY0PIDP6raE/augpQ0h
 f9rXGpQ/g/3mDzZK2MDcMPSxdTuVgHU0+FZ5EjW1ExCSEr3sIiWNAwsWmDReylK/wa
 i2YI2fEdR+lsERKX0szUJj+w7VAw13V1JerSqLxSjmh60jETW34VcFNcbzBDHA36KF
 EKpBrbHtOBvCbAVv9T1jV8HGm2WNiAkeyUlDZ+uRh3HFkpo8q2aLkw9Ot0b6VSZraH
 tCLfiu+UjF4QTcZ3oiUjFLcPTT5poV5/7cxiG2RHuTbat0hz4GSkbp5m50qf4jx9+t
 BGIChimLh8dHA==
Subject: Re: [PATCH net v3 10/10] ice: fix unsigned stat widths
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
 ivecera@redhat.com, aleksandr.loktionov@intel.com
Date: Sun, 13 Dec 2026 15:18:05 +0000
Message-ID: <179717508513.3136.17980250204393524564@kernel.org>
In-Reply-To: <20261209143152.1367868-11-poros@redhat.com>
References: <20261209143152.1367868-11-poros@redhat.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch widens four fields in struct ice_vsi from u32 to u64:
  tx_restart, tx_busy, rx_buf_failed and rx_page_failed.

--

ice: fix unsigned stat widths

This commit changes four struct ice_vsi fields (tx_restart, tx_busy,
rx_buf_failed and rx_page_failed) from u32 to u64. They are filled from
sums of the 64-bit per-ring counters, and as u32 they were truncated.
It mirrors the i40e fix in commit 3b8428b84539.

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
Can these widened counters tear on 32-bit kernels?

ice_update_vsi_ring_stats() in ice_main.c writes them with plain stores
after rcu_read_unlock(). No lock or u64_stats_sync is held:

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

ICE_STAT() uses sizeof_field(). Because of that, this change also switches
the reader in __ice_get_ethtool_stats() in ice_ethtool.c to a plain 64-bit
load, with no fetch/retry loop:

drivers/net/ethernet/intel/ice/ice_ethtool.c:__ice_get_ethtool_stats() {
    ...
	for (j = 0; j < ICE_VSI_STATS_LEN; j++) {
		p = (char *)vsi + ice_gstrings_vsi_stats[j].stat_offset;
		data[i++] = (ice_gstrings_vsi_stats[j].sizeof_stat ==
			     sizeof(u64)) ? *(u64 *)p : *(u32 *)p;
	}
    ...
}

Several paths can write these fields at the same time:

  ice_watchdog_subtask()->ice_update_vsi_stats()->ice_update_vsi_ring_stats()
    (service task, no rtnl)
  __ice_get_ethtool_stats()->ice_update_vsi_stats()
    (under rtnl)
  ice_get_stats64()->ice_update_vsi_ring_stats()
    (from dev_get_stats(), e.g. /proc/net/dev, under RCU only)

On a 32-bit build, a u64 store or load is done as two 32-bit accesses. An
ethtool -S read can land between the two halves of a store, or two writers
can interleave their halves. If the low word is carrying at that moment,
the reported value would be off by about 2^32 until the next service task
update.

The ice Kconfig has no 64BIT dependency, so 32-bit builds are possible.
As u32, each of these fields was a single-word access and could not tear.

tx_linearize and vsi->net_stats already use the same unprotected pattern.
Should these counters be covered by u64_stats_sync, as the networking
driver guidelines suggest for 64-bit stats?

>  	u16 num_q_vectors;
>  	/* tell if only dynamic irq allocation is allowed */
>  	bool irq_dyn_alloc;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209143152.1367868-1-poros%40redhat.com
