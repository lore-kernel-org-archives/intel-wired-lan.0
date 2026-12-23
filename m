Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952B7606A6A1
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 03:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=whfYUZaM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaWG544u
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 776DE80AC2;
	Wed, 23 Dec 2026 03:36:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AZGVV94k_8h5; Wed, 23 Dec 2026 03:36:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4A64680AD6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797996972;
	b=EpEk+vntr1nModHC7B3ZUYsP1t5BQoAuoHiumfT5iimJWI2GGRJwCOdK+VsQjlsltOF+
	 979ftlB/W3UQ8hFSVE2JbFD7QtE5hiscY58XJBquG0o9KI+CcOEOrarG7QNuV2Dc4BRFF
	 OifyObYEaLkOw+rMco6QZpTP2a8ZoWbSEbsfUTooPBOOvMnq9BhJgZ/0mHJ/A8qN9ybBx
	 uGzzhDSHKt74X1/kV5659MLDpYuZVPVj56BaucJ+R9+6mWl9NpsbHUUqHkGi2lQsH6O2C
	 PA7E72dYMqzLY+xUy55amu7zdMK1IWN8/suNfMKRCaE7yYe5PdaMaYJmPLvNyQalabQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797996972;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=K0Rg/Qcr6OiLVdeQJR+3yD+c/pNaTRRHjht/CaYP7wQ=;
	b=MW8C2A5wAl04YRtl2qFfKgB2HwXVVC0+j14VIWupYvqVJWZJX06G+QIGwxwr513Ne6+V
	 CtgRAiXQdDOEmwr4nITmSm1Ifpwj3d73QA2CQHv8LoS3sVON06/N7wR2d4hp6YvxLcupG
	 U/kwr4/dVew6qeTzRMDAjrPEpvF/KnFDDSV0ZtxrOSqS1QyqFf6PYyvmTg9DJtUT5wE7h
	 qgp4Tw2sw7tXwBqy6wAJHorMe8vje95tbYaOscOX0sYxgLEZRDs2sDmogY0bTS1+A+hSP
	 TuwVQjNWGSr1cgDUXmjvDQlmIyecHLN9cYtrqthM5gC+ojQgsPC/0T1Py6C9EcFHBew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797996972;
	bh=K0Rg/Qcr6OiLVdeQJR+3yD+c/pNaTRRHjht/CaYP7wQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=whfYUZaMWgpO+wcF3QTmQ+7SwKlSxevykilxgZXZGWfYwAp6qQ4yfer1ZvawQbrRF
	 6NaiAvDLLHWykdfOQAxjXL0KSyInvhzTXBDYmk8Gdh5thl11prMDgfCG/LNvK6MUFs
	 qdvaMiPrgnS5KZAMykJ8AlbYLmIjvnly5SiL4GsSy9J587KiBi922HDda9//r6ih/g
	 l2YQ2arM//BUDnN4eXoDNxJIyQ0pQ2Jy4XNfc9G2D9o0F/LxjF6BfcuTNIw87Jw71Y
	 iL04qPskGq4o2dQZgBbdeQOgoxe5FKCYE9K1GTVpBn1+Z839pG9AbrMnJjhMH+3W7n
	 O3HurD3A8UbTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A64680AD6;
	Wed, 23 Dec 2026 03:36:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AA2F13F0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 03:36:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8F75C406DF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 03:36:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id axXFfydP9j_5 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 03:36:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2DEC6406CF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FaWG544u
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2DEC6406CF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 03:36:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 649E843825;
 Wed, 23 Dec 2026 03:36:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849801F000DC;
 Wed, 23 Dec 2026 03:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797996968;
 bh=K0Rg/Qcr6OiLVdeQJR+3yD+c/pNaTRRHjht/CaYP7wQ=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=FaWG544uikSmAc1S6MhUYZVYM3intF2y7VTUQU7c1S3eoEiJFGUTCXxZU7hYzmCCv
 1DQxQd/mmZWLRYWYNhHrMXSExozndwUqDSTiy/5VPYDvDuWb5nni8VM4EcQozpubuv
 LAyyQOIyXu7fOGutZJ+JyUerRts/eCHOSzNtaJVEfVbBQHy77P6inTNNOP2OvcxtBG
 MPOFWJMz9n7SzcY2Piklw220W9c4inkMKDlThxka7BbtjGLPuOzWQWw0jsokq5k2eQ
 mbuE3Ymuh+TjO0LLR6RjSSfAvFsreg4mn01ZZMBAXjtzNidHxJg1GMg67qCZIkgNfI
 jIROBz3WXGbdQ==
Subject: Re: [PATCH net] libie: clear FW log state and guard data path on init
 failure
From: netdev-bot+sashiko@kernel.org
To: junlin_0118@163.com
Cc: aleksander.lobakin@intel.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 03:36:07 +0000
Message-ID: <179799696702.179043.9579507087947767031@kernel.org>
In-Reply-To: <20261220093448.183432-1-junlin_0118@163.com>
References: <20261220093448.183432-1-junlin_0118@163.com>
X-sashiko-severity: High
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (4) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] The patch now sets fwlog->supported = false on the two
  allocation-failure paths of libie_fwlog_init(): the rings…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a high-
  severity out-of-bounds access.
- [High] This problem wasn't introduced by this patch, but
  libie_get_fwlog_data() (fwlog.c:1125) clears each ring slot with…
- [High] This problem wasn't introduced by this patch, but ice_init_hw()
  (ice_common.c:986-1153) never undoes __fwlog_init() when a later step…
- [High] This problem wasn't introduced by this patch, but fwlog->ring
  (rings, size, head, tail and the vzalloc'd slot memory) is shared by…

--

libie: clear FW log state and guard data path on init failure

This patch clears fwlog->supported on the three failure paths of
libie_fwlog_init(). On the buffer allocation failure path it also resets
fwlog->ring.rings and fwlog->ring.size after freeing them. It adds an
early return in libie_get_fwlog_data() when the ring is NULL or has zero
size.

> diff --git a/drivers/net/ethernet/intel/libie/fwlog.c b/drivers/net/ethernet/intel/libie/fwlog.c
> index 96bba57c8a5b9..48aaa684ee23b 100644
> --- a/drivers/net/ethernet/intel/libie/fwlog.c
> +++ b/drivers/net/ethernet/intel/libie/fwlog.c
> @@ -1032,13 +1032,16 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
>  
>  		/* read the current config from the FW and store it */
>  		status = libie_aq_fwlog_get(fwlog, &fwlog->cfg);
> -		if (status)
> +		if (status) {
> +			fwlog->supported = false;
>  			return status;
> +		}
>  
>  		fwlog->ring.rings = kzalloc_objs(*fwlog->ring.rings,
>  						 LIBIE_FWLOG_RING_SIZE_DFLT);
>  		if (!fwlog->ring.rings) {
>  			dev_warn(&fwlog->pdev->dev, "Unable to allocate memory for FW log rings\n");
> +			fwlog->supported = false;
>  			return -ENOMEM;
>  		}

[Severity: Low]
Is clearing supported here, and on the libie_fwlog_alloc_ring_buffs()
failure path below, intended?

On both paths libie_aq_fwlog_get() has already succeeded, send_cmd is
valid and fwlog->cfg holds the real FW config. With supported false,
libie_fwlog_deinit() now returns early:

	/* if FW logging isn't supported it means no configuration was done */
	if (!libie_fwlog_supported(fwlog))
		return;

	/* make sure FW logging is disabled to not put the FW in a weird state
	 * for the next driver load
	 */

That skips the libie_fwlog_set() call that clears ARQ_ENA, and it also
skips libie_fwlog_unregister().

Before this patch, a kzalloc_objs() failure left rings NULL, so deinit
already skipped the free. On the buffer failure path, setting
ring.rings = NULL is enough by itself to avoid the double free.

The commit message says:

  on all three failure paths, leaving fwlog->supported true also
  allows deinit to issue FW teardown commands against an uninitialized
  instance.

Is that accurate for these two paths? Only the libie_aq_fwlog_get()
failure path leaves fwlog->cfg zeroed by its memset().

> @@ -1050,6 +1053,9 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
>  			dev_warn(&fwlog->pdev->dev, "Unable to allocate memory for FW log ring data buffers\n");
>  			libie_fwlog_free_ring_buffs(&fwlog->ring);
>  			kfree(fwlog->ring.rings);
> +			fwlog->ring.rings = NULL;
> +			fwlog->ring.size = 0;
> +			fwlog->supported = false;
>  			return status;
>  		}

[Severity: High]
This isn't a bug introduced by this patch, but it is on the same init
path. ice_init_hw() never undoes a successful __fwlog_init() when a
later step fails:

drivers/net/ethernet/intel/ice/ice_common.c:ice_init_hw() {
    ...
	status = __fwlog_init(hw);
	if (status)
		ice_debug(hw, ICE_DBG_FW_LOG, "Error initializing FW logging: %d\n",
			  status);

	status = ice_clear_pf_cfg(hw);
	if (status)
		goto err_unroll_cqinit;
    ...
err_unroll_cqinit:
	ice_destroy_all_ctrlq(hw);
	return status;
}

None of the error labels call __fwlog_deinit() or
ice_debugfs_pf_deinit(). ice_probe() just returns when ice_init_hw()
fails and does not call ice_deinit_hw().

When, for example, ice_init_nvm(), ice_get_caps() or ice_wait_fw_load()
fails, does this leak the rings array, the 1 MiB vzalloc() slot buffers
and debugfs_modules?

The PF debugfs directory created by ice_debugfs_pf_init() also stays.
Its fwlog files have private_data = &hw->fwlog, which lives in the
devlink private area that devres frees when probe fails. Could a later
read of fwlog/data (libie_debugfs_data_read()) then be a use-after-free
of the freed ice_pf?

A re-probe of the same PCI function would also fail ice_debugfs_pf_init()
with -EEXIST, so FW logging would stay disabled without any message.

[ ... ]

> @@ -1111,6 +1117,9 @@ void libie_get_fwlog_data(struct libie_fwlog *fwlog, u8 *buf, u16 len)
>  {
>  	struct libie_fwlog_data *log;
>  
> +	if (!fwlog->ring.rings || !fwlog->ring.size)
> +		return;
> +

[Severity: High]
Does this fully close the double free described in the commit message?
The normal teardown path still frees the rings and leaves the state
behind:

drivers/net/ethernet/intel/libie/fwlog.c:libie_fwlog_deinit() {
    ...
	if (fwlog->ring.rings) {
		libie_fwlog_free_ring_buffs(&fwlog->ring);
		kfree(fwlog->ring.rings);
	}
}

After this, ring.rings is still non-NULL, ring.size, head and tail are
unchanged, and fwlog->supported is still true.

struct libie_fwlog is embedded in struct ice_hw, so it survives
deinit/init cycles. Both ice_cfg_tx_topo() and devlink reload run
ice_deinit_hw() and then ice_init_hw() on the same hw:

ice_cfg_tx_topo()
  ice_deinit_hw(hw)
    libie_fwlog_deinit()     <- frees rings, pointer left dangling
  ice_init_hw(hw)
    ice_reset() or ice_create_all_ctrlq() fails
                             <- __fwlog_init() never runs,
                                supported stays true

Later, another ice_deinit_hw() runs libie_fwlog_deinit() again on the
stale state. That can come from the ice_probe() unroll, because
ice_init_dev_hw() ignores the -ENODEV from ice_cfg_tx_topo(), or from
ice_remove(). A failed ice_devlink_reinit_down() ->
ice_devlink_reinit_up() sequence followed by ice_remove() reaches the
same state.

In that second deinit, FW commands go to control queues that have been
destroyed. libie_fwlog_free_ring_buffs() writes data/data_size into
every entry of the freed rings array and calls vfree() on whatever
rings[0].data now holds. Then kfree() runs on rings a second time.

The new guard here has the same gap. After deinit, rings is non-NULL
and size is non-zero. If a re-init stops in libie_fwlog_set_supported()
or libie_aq_fwlog_get() and an ARQ FW log event is still processed,
would the memset()/memcpy() below write into freed memory?

Would it make sense to also clear rings, size, head, tail and supported
in libie_fwlog_deinit(), where the free actually happens?

[Severity: High]
This is a pre-existing issue, but this check is a lockless read. Three
paths share fwlog->ring without any lock: libie_get_fwlog_data() (run
from the ARQ service task), libie_debugfs_data_read() and
libie_fwlog_realloc_rings(). The only thing that stops a resize is a
flag test in libie_debugfs_log_size_write():

	} else if (fwlog->cfg.options & LIBIE_FWLOG_OPTION_IS_REGISTERED) {

Can the following happen when an event was queued before unregister?

CPU0 (service task)
libie_get_fwlog_data()
  log = &fwlog->ring.rings[fwlog->ring.tail];
                             CPU1 (debugfs log_size write)
                             libie_fwlog_realloc_rings()
                               libie_fwlog_free_ring_buffs(&fwlog->ring);
                               kfree(fwlog->ring.rings);
  memset(log->data, 0, PAGE_SIZE);   <- freed vmalloc memory

A reader in libie_debugfs_data_read() is still allowed after unregister
while head != tail. Could it call copy_to_user() on log->data after a
concurrent log_size write has called vfree() on it?

The reader and the ring-full path in the writer also update ring.head
concurrently, so head updates can be lost.

>  	log = &fwlog->ring.rings[fwlog->ring.tail];

[Severity: High]
This is a pre-existing issue, but libie_fwlog_init() sets size and
index for the new 256 entry array and leaves ring.head and ring.tail
unchanged:

	fwlog->ring.size = LIBIE_FWLOG_RING_SIZE_DFLT;
	fwlog->ring.index = LIBIE_FWLOG_RING_SIZE_INDEX_DFLT;

libie_fwlog_deinit() does not reset head or tail either.

If log_size was set to 2M through debugfs, libie_fwlog_realloc_rings()
grows the ring to 512 entries, and head/tail can then be anywhere in
0..511. A devlink reload (ice_devlink_reinit_down() ->
ice_devlink_reinit_up()) then has libie_fwlog_init() allocate 256
entries on the same struct with the old head and tail.

Could rings[fwlog->ring.tail] here then index past the end of the
4 KiB rings allocation? The memset()/memcpy() would then go through a
data pointer read from adjacent slab memory.

The same applies to rings[fwlog->ring.head] in libie_debugfs_data_read(),
which passes log->data to copy_to_user(). The new guard checks rings
and size but not tail < size.

>  
>  	memset(log->data, 0, PAGE_SIZE);

[Severity: High]
This isn't a bug introduced by this patch, but each slot only gets
LIBIE_AQ_MAX_BUF_LEN (4096) bytes inside one vzalloc() region:

drivers/net/ethernet/intel/libie/fwlog.c:libie_fwlog_alloc_ring_buffs() {
	nr_bytes = rings->size * LIBIE_AQ_MAX_BUF_LEN;
	mem = vzalloc(nr_bytes);
	...
		ring->data_size = LIBIE_AQ_MAX_BUF_LEN;
		ring->data = mem;
		mem += LIBIE_AQ_MAX_BUF_LEN;
}

On kernels with PAGE_SIZE larger than 4K (arm64 16K/64K, ppc64 64K),
does this memset() also clear the slots that follow? For the last
PAGE_SIZE/4096 - 1 slots, would it run past the end of the vmalloc
area? With 64K pages and the default 256 slots, a tail of 241 or more
would write up to 60 KiB past the end.

Should this clear LIBIE_AQ_MAX_BUF_LEN bytes instead of PAGE_SIZE?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220093448.183432-1-junlin_0118%40163.com
